import tensorflow as tf
from tensorflow import keras
from tensorflow.keras.layers import Input, Conv2D, MaxPooling2D, TimeDistributed, Flatten, GRU, Dense, Dropout, Reshape, ZeroPadding1D, Conv1D, BatchNormalization
from tensorflow.keras.models import Model, load_model
import numpy as np
import os


input_shape = (300, 64, 1)  # (T, H, C) 
nb_classes = 10
MODEL_PATH = r"C:\Github\These\Code\Embedded_Script\Projet\model_Ecophonic_FFT.h5"
threshold = 0.54 

# Charger le modèle
model = load_model(MODEL_PATH, compile=False)
print("Modèle chargé avec succès.")
model.summary()

# Créer une donnée de test (valeurs à 1)
x_test = np.ones((1, *input_shape), dtype=np.float32)

# Faire une prédiction
y_pred = model.predict(x_test)
y_result = (y_pred >= threshold).astype(np.int32)
print("Résultat de l'inférence :", y_result)


