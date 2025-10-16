import os
os.environ["KMP_DUPLICATE_LIB_OK"] = "TRUE"
os.environ["TF_ENABLE_ONEDNN_OPTS"] = "0"
import numpy as np
import librosa
import torch
import torch.nn as nn
import matplotlib.pyplot as plt
import matplotlib.patches as patches
import tensorflow as tf
import keras
import tf2onnx
import onnx
import matplotlib.gridspec as gridspec
import torch.nn.functional as F
from sklearn.metrics import average_precision_score, precision_score, recall_score, classification_report, precision_recall_curve, auc
from sklearn.model_selection import train_test_split
import glob
from tqdm import tqdm
import time
from random import shuffle
import pandas as pd
import xml.etree.ElementTree as ET
import json
from tensorflow.keras.models import Sequential, Model
from tensorflow.keras.layers import Layer, Conv2D, LSTM, Dense, Dropout, TimeDistributed, Flatten, Bidirectional, SeparableConv1D, GRU, MaxPooling2D, Reshape, Input, Permute, GlobalAveragePooling1D, ZeroPadding1D, Conv1D, BatchNormalization
from tensorflow.keras.models import Model
from tensorflow.keras.activations import gelu
from tensorflow.keras.callbacks import Callback, EarlyStopping
import tensorflow.keras.backend as K

print("GPUs disponibles :")
gpus = tf.config.list_physical_devices('GPU')
print(gpus)
print("TF :", tf.__version__)
print("Keras :", keras.__version__)
print("ONNX : OK")

######################################  INFO IMPORTANTES ###################################
DATASET_PATH_FFT = r'C:\Github\These\Présentation\Publications\IoTAIS\Dataset\File_mixed'
SAVE_PATH_FFT = r"C:\Github\These\Code\Embedded_Script\Projet\model_Ecophonic_FFT.keras" 
LOG_PATH_FFT = r"C:\Github\These\Code\Embedded_Script\Projet\Result_FFT.csv"

DATASET_PATH_ANA = r'C:\Github\These\Code\PNN_Master\_Datas_\Pnn_Inputs\Nouveau_DataSet_Bird\Dataset_Tensor_EcoPhonic_10c\Order4_Base64_Fq100_v2'
SAVE_PATH_ANA = r"C:\Github\These\Code\Embedded_Script\Projet\model_Ecophonic_Ana.keras" 
LOG_PATH_ANA = r"C:\Github\These\Code\Embedded_Script\Projet\Result_Ana.csv"

Mode = 1 # 0 = FFT, 1 = Analogique simulé

NUM_CLASS = 10
NUM_BINS_per_sec = 100
DURATION_sec = 3 
NUM_MEL = 64  # => image de 64 x 300 
FQ_MAX = 18000
test_split = 0.2
############################################################################################

def extract_annot(filename_annot):
    annotations = []
    if os.path.exists(filename_annot):
        try:
            root = ET.parse(filename_annot).getroot()
            for ann in root.findall('Annotation'):
                start = float(ann.find('Start_s').text)
                end = float(ann.find('End_s').text)
                class_id = int(ann.find('Id').text)
                annotations.append((start, end, class_id))
        except Exception as e:
            print(f"Erreur parsing XML ({filename_annot}): {e}")
    return annotations

def load_data_from_json_file(file_path):
    with open(file_path, 'r') as f:
        json_data = json.load(f)
    return json_data

def load_Spectre_FFT(folder, nb_classes, sample_rate=36000, duration=3, step = 2, fq_sampling = 100, n_mels=64, overlap_time = 0.0):
    wav_files = [f for f in os.listdir(folder) if f.lower().endswith('.wav')]
    wanted_shape = (n_mels, int(fq_sampling*duration))
    X = []
    Y = []
    
    # Infos sur le dataset crée
    Noise_file = 0
    File_with_label = 0
    samples_per_class = np.zeros(nb_classes, dtype=float)
    
    # Pour chaque fichier audio
    for file in tqdm(wav_files, "Create Mel-Spectrogram"):
        # Charger le fichier d'annotation associé
        label_file = os.path.join(folder, os.path.splitext(file)[0] + "_Annotation.xml")
        annotations = extract_annot(label_file)

        # Charger le signal audio et son taux d'échantillonnage
        waveform, sr = librosa.load(os.path.join(folder, file), sr=sample_rate)
        segment_length = int(sr * duration)  # nombre de samples par segment
        step_lengh = int(sample_rate * step)
        hop_length = int(sr / fq_sampling)
        # Ajout d'un padding à zéro pour compléter le signal si nécessaire
        remainder = len(waveform) % segment_length
        if remainder != 0:
            pad_width = segment_length - remainder
            waveform = np.pad(waveform, (0, pad_width), mode='constant')

        # Découper le signal en segments de N secondes (on ne garde que les segments complets)
        for i in range(0, len(waveform), step_lengh):
            seg_start_sample = i 
            seg_end_sample = i + segment_length
            segment_audio = waveform[seg_start_sample:seg_end_sample]
            if len(segment_audio) != segment_length:
                continue

            # Utilise un melspectrogramme : le nombre de bins sera n_mels (répartis sur une échelle mel)
            spec = librosa.feature.melspectrogram(y=segment_audio, 
                                                    sr=sr, 
                                                    n_mels=n_mels, 
                                                    n_fft=512, 
                                                    hop_length=hop_length)
          
            # Conversion en décibels (ou utilisation de 20 * log10)
            log_mel = librosa.power_to_db(spec, ref=np.max)
            if (log_mel.shape != wanted_shape):
                log_mel = log_mel[:wanted_shape[0], :wanted_shape[1]]

            log_mel = np.expand_dims(log_mel, axis=-1)  
            X.append(log_mel)

            # Création du label binaire pour le segment (dimension nb_classes)
            seg_start_time = i / sample_rate
            seg_end_time = seg_start_time + duration

        
            label_vector = np.zeros(nb_classes, dtype=float) 
            for (ann_start, ann_end, class_id) in annotations:
                # Vérifier que l'annotation intersecte le segment
                if ann_end > seg_start_time and ann_start < seg_end_time:
                    annotation_duration = ann_end - ann_start
                    if annotation_duration > 0:
                        if min(ann_end, seg_end_time) - max(ann_start, seg_start_time) >= overlap_time:
                            if 0 <= class_id < nb_classes:
                                label_vector[class_id] = 1
            Y.append(label_vector)
            samples_per_class += label_vector  # cumul pour chaque classe
            if sum(label_vector) == 0:
                Noise_file += 1
            else :
                File_with_label += 1

    # Conversion en tableaux numpy
    cepstrum_array = np.array(X)   # forme : (nb_segments_total, n_mels, desired_frames)
    label_array = np.array(Y)      # forme : (nb_segments_total, nb_classes)
    
    # Mélange synchronisé
    indices = np.arange(len(cepstrum_array))
    np.random.shuffle(indices)

    cepstrum_array = cepstrum_array[indices]
    label_array = label_array[indices]

    print (f"File with label : {File_with_label}")
    print(f"Sample per class : {samples_per_class}")
    print (f"Noise file : {Noise_file}")
    print (f"Temps de fenêtrage : {duration}s")
    return cepstrum_array, label_array, samples_per_class

def load_Spectre_ANA(folder, nb_classes, shuffle_order = False):
    list_data = []
    list_label = []
    shape_tensor = None

    Noise_file = 0
    File_with_label = 0
    samples_per_class = np.zeros(nb_classes, dtype=float)

    if os.path.exists(folder):
        files = os.listdir(folder)
        if shuffle_order :
            shuffle(files)  # Randomize datas
     
        for i in tqdm(range(len(files)), desc="Progress"):
            file_path = os.path.join(folder, files[i])
            data = load_data_from_json_file(file_path)  
            list_data.append(np.array(data['Tensor']).reshape(data['TensorShape']))
            
            label = np.zeros(nb_classes)
            for i in range(0,len(data['Label']), 3):
                label[data['Label'][i]] = 1
            samples_per_class += label  # cumul pour chaque classe
            if sum(label) == 0:
                Noise_file += 1
            else :
                File_with_label += 1
            list_label.append(label) 

        # for tensor shape verification
        shape_tensor = data['TensorShape']
             
    else:
        raise Exception("The folder does not exist")

    if shape_tensor[-1] > 3 :
        shape = (len(list_data),) + tuple(shape_tensor) + (1,)
        print("\n======================== Tensors Loader Error ===============================")
        print("/!\\ The shape of the tensors loaded are strange... Did you forget the channel value at the end (basically 1 or 3) ?")
        print("I will suppose that you forgot it... It will cause problem in convolution so I set the new shape as : ")
        print(shape)
        print("=============== see GetDatasFromZeroFormat() =====================")
    else:
        shape = (len(list_data),) + tuple(shape_tensor)

    x = np.concatenate(list_data, axis=0).reshape(shape).astype(np.float32)
    y = np.concatenate(list_label, axis=0).reshape((len(list_label),) + list_label[0].shape).astype(np.float32)

    print (f"File with label : {File_with_label}")
    print(f"Sample per class : {samples_per_class}")
    print (f"Noise file : {Noise_file}")
    return  x, y, samples_per_class

def permute_images(x):
    return np.transpose(x, (0, 2, 1, 3))  # (num_sample, 64, 300, 1) -> (num_sample, 300, 64, 1)

def EcoPhonic_Embedded(input_shape, nb_classes):
    inputs = Input(shape=input_shape)
    # Convolutions
    x = Conv2D(8, kernel_size=3, activation='relu', padding='same')(inputs)
    x = MaxPooling2D(pool_size=(2, 2))(x) # ↓ temps / ↓ fréquence
    x = Conv2D(16, kernel_size=3, activation='relu', padding='same')(x)
    x = MaxPooling2D(pool_size=(1, 2))(x) # ↓ fréquence
    x = Reshape((150, 256))(x)  # doit être écrit en dure ... obligé

    # GRU unidirectionnel
    x = Dropout(0.25)(x)
    x = GRU(64, return_sequences = False)(x)

    # Dense layers
    x = Dense(64, activation='relu')(x)
    x = Dropout(0.3)(x)
    outputs = Dense(nb_classes, activation='sigmoid')(x)
    return Model(inputs=inputs, outputs=outputs)

def f1_m(y_true, y_pred):
    y_pred = K.round(y_pred)  # binarisation (seuil = 0.5)
    tp = K.sum(K.cast(y_true * y_pred, 'float'), axis=0)
    fp = K.sum(K.cast((1 - y_true) * y_pred, 'float'), axis=0)
    fn = K.sum(K.cast(y_true * (1 - y_pred), 'float'), axis=0)

    precision = tp / (tp + fp + K.epsilon())
    recall = tp / (tp + fn + K.epsilon())
    f1 = 2 * precision * recall / (precision + recall + K.epsilon())

    return K.mean(f1)  # Macro F1

def weighted_binary_crossentropy(class_weights, pos_weight = 8.0, neg_weight = 5.0):
    """
    Retourne une fonction de perte qui pondère différemment les erreurs positives et négatives.
    pos_weight : facteur de pondération pour les exemples positifs (y_true=1)
    neg_weight : facteur de pondération pour les exemples négatifs (y_true=0)
    """
    def loss(y_true, y_pred):
        # Pour éviter log(0)
        y_pred = K.clip(y_pred, K.epsilon(), 1 - K.epsilon())
        loss_positive = pos_weight * y_true * K.log(y_pred)
        loss_negative = neg_weight * (1 - y_true) * K.log(1 - y_pred)
        loss = -(loss_positive + loss_negative)
        loss *= class_weights
        return K.mean(loss)
    return loss

def find_best_f1(y_true, y_probs):
    precision, recall, thresholds = precision_recall_curve(y_true, y_probs)
    f1_scores = 2 * (precision * recall) / (precision + recall + 1e-8)
    best_idx = np.argmax(f1_scores)
    best_threshold = thresholds[best_idx] if best_idx < len(thresholds) else 0.5
    best_f1 = f1_scores[best_idx]
    return best_f1, best_threshold, precision, recall, thresholds

if __name__ == "__main__":
    print("Load dataset...")
    if Mode :
        cepstrum_array, label_array, samples_per_class = load_Spectre_ANA(DATASET_PATH_ANA, NUM_CLASS)
        SAVE_PATH = SAVE_PATH_ANA
        LOG_PATH = LOG_PATH_ANA
    else : 
        cepstrum_array, label_array, samples_per_class = load_Spectre_FFT(DATASET_PATH_FFT, NUM_CLASS, sample_rate= 2*FQ_MAX, duration=3, fq_sampling=100, overlap_time=0.5)
        SAVE_PATH = SAVE_PATH_FFT
        LOG_PATH = LOG_PATH_FFT
        
    datas = permute_images(cepstrum_array) # image (N, 300, 64, 1)
    train_data, test_data, train_labels, test_labels = train_test_split(datas, label_array, test_size=test_split, random_state=8)
    input_shape = (train_data.shape[1], train_data.shape[2], train_data.shape[3]) 

    #### Informations ####
    print(f"Input Shape : {input_shape}")
    print(f"Sample per class : {samples_per_class}")
    epsilon = 1e-5
    class_weights = np.sum(samples_per_class) / (len(samples_per_class) * (samples_per_class + epsilon))
    print("Classe weights :" , class_weights)
    print("Datas have been loaded...", flush= True)

    #### Model ####
    model = EcoPhonic_Embedded(input_shape, NUM_CLASS)
    model.summary()
    model.compile(optimizer='adam', loss=weighted_binary_crossentropy(class_weights=class_weights, pos_weight=6, neg_weight = 3), metrics=['accuracy', f1_m])
    ############################################################

    #### Learning #####
    start_time = time.time()
    early_stopping = EarlyStopping(monitor='val_loss', patience=5, restore_best_weights=True, verbose=1)
    print("Start Learning...")
    model.fit(train_data, train_labels, epochs= 100, batch_size=64, validation_split=0.2, verbose = 1, 
                            callbacks=[early_stopping]) 
    end_time = time.time()
    print(f"Execution time: {end_time - start_time:.2f} seconds")
    ###################

    ### Prediction 
    y_test_pred = model.predict(test_data)
    y_test_flat = test_labels.flatten()
    y_test_pred_flat = y_test_pred.flatten()
    f1_test, th_test, precision, recall, thresholds = find_best_f1(y_test_flat, y_test_pred_flat)
    pr_auc = auc(recall, precision)
    print(f"F1-score {f1_test} | Pr-AUC {pr_auc} | Threshold {th_test}")

    ###### Save #####

    os.makedirs(os.path.dirname(SAVE_PATH), exist_ok=True)
    model.save(SAVE_PATH)
    model.save(SAVE_PATH.replace(".keras", ".h5"))
    print(f"Model sauvegardé : {SAVE_PATH}")


    # Génération de la courbe PR pour l'ensemble de test
    plt.figure()
    plt.plot(recall, precision, label=f'AUC = {pr_auc:.4f}')
    plt.xlabel("Recall")
    plt.ylabel("Precision")
    plt.title("Courbe Precision-Recall - Ensemble de test")
    plt.legend()
    plt.show()

    # Sauvegarde des données PR en CSV
    df_pr = pd.DataFrame({
        "threshold": list(thresholds) + [1.0],
        "precision": list(precision),
        "recall": list(recall)
    })

    df_pr.to_csv(LOG_PATH, index=False)
    print(f"✅ Données PR test sauvegardées en CSV : {LOG_PATH}")
    # Sauvegarde d'un résumé des scores globaux en JSON
    summary = {
        "th_test": float(th_test),
        "f1_test": float(f1_test),
        "pr_auc_test": float(pr_auc)
    }
    summary_json_path = LOG_PATH.replace(".csv","_evaluation_summary.json")
    with open(summary_json_path, "w") as f:
        json.dump(summary, f, indent=4)
    print(f"📄 Résumé des scores sauvegardé : {summary_json_path}")
