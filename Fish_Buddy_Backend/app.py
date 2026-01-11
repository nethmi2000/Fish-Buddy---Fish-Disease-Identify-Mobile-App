# import numpy as np
# from fastapi import FastAPI, UploadFile, File, HTTPException
# from keras.models import load_model # Updated import for Keras 3.x
# from PIL import Image
# import io
# import os

# # --- Configuration ---
# MODEL_PATH = 'model/fish_model.h5'
# IMAGE_SIZE = (224, 224)

# # Define the classes based on your dataset folder names (must be in the same order as your training data)
# # Define the classes based on your dataset folder names (must be in the same order as your training data)
# # NOTE: Replace these with your actual 7 class names from the 'Train' folder
# CLASS_NAMES = [
#     'Bacterial diseases - Aeromoniasis',
#     'Bacterial gill disease',
#     'Bacterial Red disease',
#     'Fungal diseases Saprolegniasis',
#     'Healthy Fish',
#     'Parasitic diseases',
#     'Viral diseases White tail disease'
# ]

# # --- App Setup ---
# app = FastAPI(title="Fish Buddy ML API")

# # --- Global Model and Data ---
# model = None
# DISEASE_INFO = {
#     'Bacterial diseases - Aeromoniasis': {
#         'medicine': 'Oxytetracycline, Erythromycin, or Furan-2 antibiotics.',
#         'details': 'Often causes hemorrhagic septicemia, leading to red lesions, ulcers, and fin/tail rot. Requires prompt antibiotic treatment and water quality improvement.',
#         'is_disease': True
#     },
#     'Bacterial gill disease': {
#         'medicine': 'Potassium Permanganate, Chloramine-T, or Copper Sulfate dips.',
#         'details': 'Caused by external bacteria (like Flavobacterium). Leads to rapid breathing, flaring gills, and eventual suffocation due to gill destruction.',
#         'is_disease': True
#     },
#     'Bacterial Red disease': {
#         'medicine': 'Triple Sulfa, Kanamycin, or medicated food (e.g., Metronidazole-infused).',
#         'details': 'A broad category for bacterial infections causing visible redness, inflammation, and blood streaks, often linked to internal stress or poor water conditions.',
#         'is_disease': True
#     },
#     'Fungal diseases Saprolegniasis': {
#         'medicine': 'Methylene Blue bath, Malachite Green, or Aquarium Salt treatment.',
#         'details': 'A common fungal infection that appears as white, cotton-like patches on the skin, fins, or mouth, usually attacking fish stressed by injury or poor water.',
#         'is_disease': True
#     },
#     'Healthy Fish': {
#         'medicine': 'No medicine needed. Maintain stable water temperature and quality.',
#         'details': 'The fish is healthy and shows no visible signs of disease or stress. Focus on prevention through optimal care.',
#         'is_disease': False
#     },
#     'Parasitic diseases': {
#         'medicine': 'Praziquantel (for flukes/worms), Formalin, or Copper-based treatments.',
#         'details': 'A broad category including external (like Ich, anchor worm) and internal parasites. Symptoms vary but include lethargy, scratching, and visible spots/worms.',
#         'is_disease': True
#     },
#     'Viral diseases White tail disease': {
#         'medicine': 'No known cure exists for most viral diseases. Supportive care and isolation are essential.',
#         'details': 'A serious viral infection characterized by a milky white appearance in the tail muscle, leading to stiffness and mortality. Focus on preventing spread.',
#         'is_disease': True
#     },
# }


# # --- Utility Functions ---

# def load_ml_model():
#     """Loads the trained Keras model from the specified path."""
#     global model
#     try:
#         model = load_model(MODEL_PATH, compile=False)
#         print("ML Model loaded successfully.")
#     except Exception as e:
#         print(f"Error loading model: {e}")
#         # Optionally, raise an error if model loading is critical
#         # raise RuntimeError("Failed to load model on startup.")

# @app.on_event("startup")
# async def startup_event():
#     """Event handler run when the FastAPI server starts."""
#     load_ml_model()

# def preprocess_image(image_bytes: bytes):
#     """Opens, resizes, and scales the image for model prediction."""
#     try:
#         image = Image.open(io.BytesIO(image_bytes))
#         image = image.resize(IMAGE_SIZE)
#         image_array = np.asarray(image)
#         # Ensure image has 3 color channels (RGB)
#         if image_array.ndim == 2: # Grayscale image
#             image_array = np.stack((image_array,) * 3, axis=-1)

#         # Normalize the image (since training used 1./255 scaling)
#         image_array = image_array / 255.0
#         # Add batch dimension (model expects shape: (1, 224, 224, 3))
#         return np.expand_dims(image_array, axis=0)

#     except Exception as e:
#         raise HTTPException(status_code=400, detail=f"Image processing failed: {e}")

# # --- API Endpoint ---

# @app.post("/predict_disease/")
# async def predict_disease(file: UploadFile = File(...)):
#     """Receives an image, predicts the fish disease, and returns details."""

#     if model is None:
#         raise HTTPException(status_code=503, detail="Model is not loaded or available.")
    
#     # 1. Read image bytes
#     image_bytes = await file.read()
    
#     # 2. Preprocess image
#     processed_image = preprocess_image(image_bytes)
    
#     # 3. Make prediction
#     predictions = model.predict(processed_image)
    
#     # 4. Get results
#     predicted_class_index = np.argmax(predictions[0])
#     predicted_class = CLASS_NAMES[predicted_class_index]
#     confidence = float(predictions[0][predicted_class_index])
    
#     # 5. Get additional info
#     result_info = DISEASE_INFO.get(predicted_class, {
#         'medicine': 'N/A',
#         'details': 'Unknown disease, please consult an expert.',
#         'is_disease': True
#     })

#     return {
#         "predicted_disease": predicted_class,
#         "confidence": round(confidence, 4), # Round for cleaner output
#         "medicine_recommendation": result_info['medicine'],
#         "disease_details": result_info['details'],
#         "is_disease": result_info['is_disease']
#     }

# # --- Root Check ---
# @app.get("/")
# def read_root():
#     return {"message": "Fish Buddy Backend API is running."}


import numpy as np
from fastapi import FastAPI, UploadFile, File, HTTPException
from keras.models import load_model
from PIL import Image
import io
import os
from pydantic import BaseModel # Keep Pydantic for defining the overall structure of complex objects if needed, but not strictly for this file upload

# --- Configuration ---
MODEL_PATH = 'model/fish_model.h5'
IMAGE_SIZE = (224, 224)

# Define the classes based on your dataset folder names
CLASS_NAMES = [
    'Bacterial diseases - Aeromoniasis',
    'Bacterial gill disease',
    'Bacterial Red disease',
    'Fungal diseases Saprolegniasis',
    'Healthy Fish',
    'Parasitic diseases',
    'Viral diseases White tail disease'
]

# --- App Setup ---
app = FastAPI(title="Fish Buddy ML API")

# --- Global Model and Data ---
model = None
DISEASE_INFO = {
    'Bacterial diseases - Aeromoniasis': {
        'medicine': 'Oxytetracycline, Erythromycin, or Furan-2 antibiotics.',
        'details': 'Often causes hemorrhagic septicemia, leading to red lesions, ulcers, and fin/tail rot. Requires prompt antibiotic treatment and water quality improvement.',
        'is_disease': True
    },
    'Bacterial gill disease': {
        'medicine': 'Potassium Permanganate, Chloramine-T, or Copper Sulfate dips.',
        'details': 'Caused by external bacteria (like Flavobacterium). Leads to rapid breathing, flaring gills, and eventual suffocation due to gill destruction.',
        'is_disease': True
    },
    'Bacterial Red disease': {
        'medicine': 'Triple Sulfa, Kanamycin, or medicated food (e.g., Metronidazole-infused).',
        'details': 'A broad category for bacterial infections causing visible redness, inflammation, and blood streaks, often linked to internal stress or poor water conditions.',
        'is_disease': True
    },
    'Fungal diseases Saprolegniasis': {
        'medicine': 'Methylene Blue bath, Malachite Green, or Aquarium Salt treatment.',
        'details': 'A common fungal infection that appears as white, cotton-like patches on the skin, fins, or mouth, usually attacking fish stressed by injury or poor water.',
        'is_disease': True
    },
    'Healthy Fish': {
        'medicine': 'No medicine needed. Maintain stable water temperature and quality.',
        'details': 'The fish is healthy and shows no visible signs of disease or stress. Focus on prevention through optimal care.',
        'is_disease': False
    },
    'Parasitic diseases': {
        'medicine': 'Praziquantel (for flukes/worms), Formalin, or Copper-based treatments.',
        'details': 'A broad category including external (like Ich, anchor worm) and internal parasites. Symptoms vary but include lethargy, scratching, and visible spots/worms.',
        'is_disease': True
    },
    'Viral diseases White tail disease': {
        'medicine': 'No known cure exists for most viral diseases. Supportive care and isolation are essential.',
        'details': 'A serious viral infection characterized by a milky white appearance in the tail muscle, leading to stiffness and mortality. Focus on preventing spread.',
        'is_disease': True
    },
}


# --- Utility Functions ---

def load_ml_model():
    """Loads the trained Keras model from the specified path."""
    global model
    try:
        model = load_model(MODEL_PATH, compile=False)
        print("ML Model loaded successfully.")
    except Exception as e:
        print(f"Error loading model: {e}")
        # If the model path is wrong, this will print the error but let the app run (with a 503 error for prediction)

@app.on_event("startup")
async def startup_event():
    """Event handler run when the FastAPI server starts."""
    load_ml_model()

def preprocess_image(image_bytes: bytes):
    """Opens, resizes, and scales the image for model prediction."""
    try:
        # 1. Open image from raw bytes (received from UploadFile)
        image = Image.open(io.BytesIO(image_bytes))
        
        # 2. Resize and prepare array
        image = image.resize(IMAGE_SIZE)
        image_array = np.asarray(image)
        
        # 3. Ensure image has 3 color channels (RGB)
        if image_array.ndim == 2: # Grayscale image
            image_array = np.stack((image_array,) * 3, axis=-1)

        # 4. Normalize (0 to 1 scaling)
        image_array = image_array / 255.0
        
        # 5. Add batch dimension (model expects shape: (1, 224, 224, 3))
        return np.expand_dims(image_array, axis=0)

    except Exception as e:
        # Returns a 400 Bad Request if image is invalid
        raise HTTPException(status_code=400, detail=f"Image processing failed: {e}")

# --- API Endpoint ---

@app.post("/predict_disease/")
async def predict_disease(file: UploadFile = File(...)):
    """Receives an image via Multipart Form Data, predicts the fish disease, and returns details."""

    if model is None:
        raise HTTPException(status_code=503, detail="Model is not loaded or available.")
    
    # 1. Read image bytes from the file object
    image_bytes = await file.read()
    
    # 2. Preprocess image
    processed_image = preprocess_image(image_bytes)
    
    # 3. Make prediction
    predictions = model.predict(processed_image)
    
    # 4. Get results
    predicted_class_index = np.argmax(predictions[0])
    predicted_class = CLASS_NAMES[predicted_class_index]
    
    # 5. Get additional info
    result_info = DISEASE_INFO.get(predicted_class, {
        'medicine': 'N/A',
        'details': 'Unknown disease, please consult an expert.',
        'is_disease': True
    })

    # ⭐️ 6. Return response with keys matching the Flutter client's expectations
    return {
        # Note: We are using the predicted class name for both 'fishName' and 'disease' 
        # as a simplification since the model only predicts the disease class.
        "fishName": "Fish Species Detected: N/A (Class: " + predicted_class + ")",
        "disease": predicted_class, # This is the primary result
        "medicine": result_info['medicine'],
        "description": result_info['details'],
        # "confidence": round(float(predictions[0][predicted_class_index]), 4), # Confidence is no longer required by Flutter details screen
    }

# --- Root Check ---
@app.get("/")
def read_root():
    return {"message": "Fish Buddy Backend API is running."}