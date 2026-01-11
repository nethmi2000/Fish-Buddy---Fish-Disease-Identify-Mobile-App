import os
import numpy as np
import tensorflow as tf
from keras.applications import MobileNetV2
from keras.models import Model
from keras.layers import Dense, GlobalAveragePooling2D
from keras.optimizers import Adam
from tensorflow.keras.preprocessing.image import ImageDataGenerator
from keras.callbacks import ModelCheckpoint

# --- Configuration ---
DATASET_PATH = 'dataset/'
TRAIN_DIR = os.path.join(DATASET_PATH, 'Train')
VAL_DIR = os.path.join(DATASET_PATH, 'Validation')
MODEL_SAVE_PATH = 'model/fish_model.h5'
IMAGE_SIZE = (224, 224)
BATCH_SIZE = 32
NUM_EPOCHS = 15

# Create model directory if it doesn't exist
os.makedirs('model', exist_ok=True)

# 1. Prepare Data Generators
print("--- 1. Preparing Data Generators ---")
# Use Keras ImageDataGenerator for augmentation and scaling
train_datagen = ImageDataGenerator(
    rescale=1./255,
    rotation_range=20,
    width_shift_range=0.2,
    height_shift_range=0.2,
    shear_range=0.2,
    zoom_range=0.2,
    horizontal_flip=True,
    fill_mode='nearest'
)

val_datagen = ImageDataGenerator(rescale=1./255) # Only rescale validation data

train_generator = train_datagen.flow_from_directory(
    TRAIN_DIR,
    target_size=IMAGE_SIZE,
    batch_size=BATCH_SIZE,
    class_mode='categorical'
)

validation_generator = val_datagen.flow_from_directory(
    VAL_DIR,
    target_size=IMAGE_SIZE,
    batch_size=BATCH_SIZE,
    class_mode='categorical'
)

# Get number of classes
NUM_CLASSES = train_generator.num_classes
print(f"Detected {NUM_CLASSES} classes.")

# 2. Build the Model (Transfer Learning with MobileNetV2)
print("--- 2. Building Model Architecture ---")
# Load MobileNetV2 pre-trained on ImageNet
base_model = MobileNetV2(
    weights='imagenet',
    include_top=False,
    input_shape=(IMAGE_SIZE[0], IMAGE_SIZE[1], 3)
)

# Freeze the layers of the base model
for layer in base_model.layers:
    layer.trainable = False

# Add custom layers for classification
x = base_model.output
x = GlobalAveragePooling2D()(x)
x = Dense(1024, activation='relu')(x)
predictions = Dense(NUM_CLASSES, activation='softmax')(x)

# Final model to train
model = Model(inputs=base_model.input, outputs=predictions)

# 3. Compile the Model
print("--- 3. Compiling Model ---")
model.compile(
    optimizer=Adam(learning_rate=0.001),
    loss='categorical_crossentropy',
    metrics=['accuracy']
)

# Set up model checkpoint to save the best model weights
checkpoint = ModelCheckpoint(
    filepath=MODEL_SAVE_PATH,
    monitor='val_accuracy',
    save_best_only=True,
    mode='max',
    verbose=1
)

# 4. Train the Model
print(f"--- 4. Starting Training for {NUM_EPOCHS} Epochs ---")
model.fit(
    train_generator,
    steps_per_epoch=train_generator.samples // BATCH_SIZE,
    epochs=NUM_EPOCHS,
    validation_data=validation_generator,
    validation_steps=validation_generator.samples // BATCH_SIZE,
    callbacks=[checkpoint]
)

print("\n\n✅ Training Complete!")
print(f"✅ Model saved to {MODEL_SAVE_PATH}")