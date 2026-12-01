
import joblib
import pandas as pd
from flask import Flask, request, jsonify
from flask_cors import CORS

# Create Flask application
app = Flask(__name__)
CORS(app)

# Load trained model and preprocessor
model_package = joblib.load('diabetes_prediction_model.pkl')

preprocessor = model_package['preprocessor']
model = model_package['model']

# Required features
required_features = [
    'gender',
    'age',
    'hypertension',
    'heart_disease',
    'smoking_history',
    'bmi',
    'HbA1c_level',
    'blood_glucose_level'
]

# Home route
@app.route('/')
def home():
    return jsonify({
        'message': 'Diabetes Prediction API is running!'
    })

# Prediction route
@app.route('/predict', methods=['POST'])
def predict():

    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({
            'error': 'Invalid JSON data'
        }), 400

    missing_features = [
        feature for feature in required_features
        if feature not in data
    ]

    if missing_features:
        return jsonify({
            'error': 'Missing required features',
            'missing': missing_features
        }), 400

    try:
        input_data = pd.DataFrame([data])

        processed_data = preprocessor.transform(input_data)

        prediction = model.predict(processed_data)

        result = (
            'Diabetes'
            if prediction[0] == 1
            else 'No Diabetes'
        )

        return jsonify({
            'prediction': int(prediction[0]),
            'result': result
        })

    except Exception as e:
        return jsonify({
            'error': str(e)
        }), 500


# Run Flask server
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
