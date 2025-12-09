import os
os.environ["KMP_DUPLICATE_LIB_OK"] = "TRUE"
os.environ["TF_ENABLE_ONEDNN_OPTS"] = "0"
import numpy as np
import librosa
import matplotlib.pyplot as plt
import matplotlib.gridspec as gridspec
from matplotlib.patches import Rectangle

from tensorflow.keras.models import load_model
import xml.etree.ElementTree as ET

os.environ["TF_GPU_ALLOCATOR"] = "cuda_malloc_async"

MODEL_PATH = r"C:\Github\These\Code\Embedded_Script\Projet\model_Ecophonic_FFT.keras" 
TEST_AUDIO = r"C:\Github\These\Présentation\Publications\IoTAIS\Dataset\File_mixed\CoPa_0.wav"
ANNOTATION_FILE = TEST_AUDIO.replace(".wav", "_Annotation.xml")
LOG_PATH = r"C:\Github\These\Code\Embedded_Script\Projet\Result_Test_Inference.csv"
CLASS_NAME = ['TuMe','CoCo', 'CyCa', 'AlAr', 'CoPa', 'CaCa', 'FrCo', 'HiRu', 'LuMe', 'ErRu'] # mappage Label - Classe

NUM_CLASS = len(CLASS_NAME)
THRESHOLD = 0.54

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

def load_sample_FFT_Mode(file, annot_file, nb_classes, sample_rate=36000, duration=3, fq_sampling = 100, n_mels=64, overlap_time = 0.0, n_fft = 512):
    # wanted_shape = (n_mels, int(fq_sampling*duration))
    X = []
    Y = []
    times = []
    
    # Charger le fichier d'annotation associé
    annotations = extract_annot(annot_file)

    # Charger le signal audio et son taux d'échantillonnage
    waveform, sr = librosa.load(file, sr=sample_rate)
    hop_length = int(sr / fq_sampling)
    segment_length = (round(fq_sampling * duration) - 1) * hop_length + n_fft # nombre de samples par segment 
    
    # Ajout d'un padding à zéro pour compléter le signal si nécessaire
    remainder = len(waveform) % segment_length
    if remainder != 0:
        pad_width = segment_length - remainder
        waveform = np.pad(waveform, (0, pad_width), mode='constant')

    # Découper le signal en segments de N secondes (on ne garde que les segments complets)
    for i in range(0, len(waveform), segment_length):
        seg_start_sample = i 
        seg_end_sample = i + segment_length
        segment_audio = waveform[seg_start_sample:seg_end_sample]
       

        # path = r"C:\Github\These\Code\Embedded_Script\Project-EcoPhonic\CoPa_0_start_audio_3s.txt"
        # with open(path, "w", encoding="utf-8") as f:
        #     for i in range(0, len(segment_audio), 15):
        #         chunk = segment_audio[i:i+15]
        #         f.write(",".join(f"{float(x):.6f}" for x in chunk) + ",\n")

                
        # Utilise un melspectrogramme : le nombre de bins sera n_mels (répartis sur une échelle mel)
        spec = librosa.feature.melspectrogram(y=segment_audio, sr=sr, n_mels=n_mels, n_fft=n_fft, hop_length=hop_length,center=False)
        log_mel = librosa.power_to_db(spec, ref=np.max)  # Conversion en décibels (ou utilisation de 20 * log10)
        # if (log_mel.shape != wanted_shape):
        #     log_mel = log_mel[:wanted_shape[0], :wanted_shape[1]]
        log_mel = np.transpose(log_mel)
        log_mel = np.expand_dims(log_mel, axis=-1) 
        print(log_mel.shape) 
        X.append(log_mel)

        # Création du label binaire pour le segment (dimension nb_classes)
        seg_start_time = round(i / sample_rate, 2)
        seg_end_time = seg_start_time + duration
        times.append((seg_start_time, seg_end_time))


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

    

    return np.array(X),  np.array(Y) , times
 
def classes_to_text(binary, labels):
    if len(binary) != len(labels):
        raise ValueError("binary and labels must have the same length.")
    return " - ".join(lbl for v, lbl in zip(binary, labels) if bool(v)) or "None"

def print_aligned_report(times, predictions, Y, CLASS_NAME, THRESHOLD=0.5):
    # Build rows
    headers = ["Start_s", "End_s", "Ground Truth", "Detection"]
    rows = []
    for i in range(len(times)):
        pred_bin = (predictions[i] >= THRESHOLD).astype(np.int16)
        pred_text = classes_to_text(pred_bin, CLASS_NAME)
        gt_text = classes_to_text(Y[i], CLASS_NAME)

        start_s = f"{times[i][0]:.2f}"
        end_s   = f"{times[i][1]:.2f}"
        rows.append([start_s, end_s, gt_text, pred_text])

    # Compute dynamic column widths
    widths = [
        max(len(headers[c]), max(len(r[c]) for r in rows) if rows else 0)
        for c in range(len(headers))
    ]

    # Build format strings (numbers right-aligned, text left-aligned)
    fmt_header = f"{{:>{widths[0]}}} | {{:>{widths[1]}}} | {{:<{widths[2]}}} | {{:<{widths[3]}}}"
    fmt_row    = f"{{:>{widths[0]}}} | {{:>{widths[1]}}} | {{:<{widths[2]}}} | {{:<{widths[3]}}}"

    # Print header and separator
    print(fmt_header.format(*headers))
    sep = "-".join("-" * w for w in widths)
    # Add extra dashes for the separators around pipes to look nice
    print(sep[0:widths[0]] + "-+-" + sep[widths[0]+1:widths[0]+widths[1]+2] + "-+-" +
          sep[widths[0]+widths[1]+3:widths[0]+widths[1]+widths[2]+4] + "-+-" +
          "-" * widths[3])

    # Print rows
    for r in rows:
        print(fmt_row.format(*r))

def plot_spectrogram_with_segments(audio_path, times, predictions, gt, CLASS_NAME, THRESHOLD=0.5, sample_rate=36000, fq_sampling=100, n_mels=64, n_fft=512, center=True):
    """
    Draw a log-mel spectrogram of the whole file and overlay green/red rectangles
    per segment depending on prediction correctness (exact match after thresholding).

    Green = prediction matches GT for that segment (all classes).
    Red   = otherwise.

    times : list/array of (start_s, end_s)
    predictions : shape: (N, C) probabilities or logits
    gt :  shape: (N, C) binary ground truth
    """
    # --- Load audio ---
    y, sr = librosa.load(audio_path, sr=sample_rate)
    dur_s = len(y) / sr

    # --- Spectrogram ---
    hop_length = int(round(sr / fq_sampling))
    S = librosa.feature.melspectrogram(y=y, sr=sr, n_mels=n_mels, n_fft=n_fft, hop_length=hop_length, center=center)
    S_db = librosa.power_to_db(S, ref=np.max)

    # --- Plot spectrogram (time axis in seconds) ---
    # Map frames to seconds: frame i -> time i * hop_length / sr
    T_frames = S_db.shape[1]
    t_max = T_frames * hop_length / sr
    fig, ax = plt.subplots(figsize=(12, 4.5))
    im = ax.imshow( S_db, origin="lower", aspect="auto", extent=[0, t_max, 0, n_mels] ) # x: seconds, y: mel index

    cbar = plt.colorbar(im, ax=ax)
    cbar.set_label("dB")
    ax.set_xlabel("Time (s)")
    ax.set_ylabel("Mel bins")
    ax.set_title("Log-Mel Spectrogram with Segment Predictions")

    # --- Overlay rectangles per segment ---
    predictions = np.asarray(predictions)
    gt = np.asarray(gt).astype(bool)
    n_segments = len(times)

    if predictions.ndim != 2 or gt.ndim != 2 or predictions.shape != gt.shape:
        raise ValueError("predictions and gt must both be (N, C) and have same shape.")

    for i in range(n_segments):
        start_s, end_s = times[i]
        # clip to file duration to avoid drawing outside
        start_s = max(0.0, float(start_s))
        end_s = min(float(end_s), dur_s)
        if end_s <= start_s:
            continue

        # Threshold predictions for this segment
        pred_bin = (predictions[i] >= THRESHOLD)
        gt_bin = gt[i]

        correct = np.array_equal(pred_bin, gt_bin)

        # Rectangle across full height
        color = (0, 1, 0, 0.15) if correct else (0.85, 0, 0, 0.15)  # green/red (alpha)
        edge  = (0.2, 1, 0, 0.9)  if correct else (1.0, 0, 0, 0.9)

        rect = Rectangle( (start_s+0.1, 3), (end_s - start_s)-0.1, n_mels-10, linewidth=2.0, edgecolor=edge, facecolor=color)
        ax.add_patch(rect)

        # Text annotation (pred and GT) near the top of the box
        pred_text = classes_to_text(pred_bin, CLASS_NAME)
        gt_text = classes_to_text(gt_bin, CLASS_NAME)
        label = f"Pred: {pred_text}\nGT:   {gt_text}"
        ax.text(
            x=start_s + 0.01 * (end_s - start_s),
            y=n_mels - 3,
            s=label,
            va="top",
            ha="left",
            fontsize=9,
            color="white",
            bbox=dict(facecolor="black", alpha=0.35, boxstyle="round,pad=0.2")
        )

    plt.tight_layout()
    plt.show()

if __name__ == "__main__":

    print(f"Analyse de: {os.path.basename(TEST_AUDIO)}")
    model = load_model(MODEL_PATH, compile=False)
    input_shape = model.input_shape  # Exemple : (None, 64, 98, 1)
    spec_shape = (input_shape[1], input_shape[2])

    X, Y, times = load_sample_FFT_Mode(TEST_AUDIO, ANNOTATION_FILE, NUM_CLASS, duration=3)
    predictions = model.predict(X)

    # Affichage
    print_aligned_report(times, predictions, Y, CLASS_NAME, THRESHOLD=THRESHOLD)

    # Visualisation
    plot_spectrogram_with_segments(TEST_AUDIO, times, predictions, Y, CLASS_NAME, THRESHOLD)
