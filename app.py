import streamlit as st
import numpy as np
import joblib

# Load trained model
model = joblib.load("risk_model.pkl")

st.title("Healthcare Risk Stratification App")

age = st.number_input("Age", min_value=0, max_value=120, value=68)
stay = st.number_input("Length of stay (days)", min_value=0, value=13)
cost = st.number_input("Treatment Cost", min_value=0.0, value=4443.0)

if st.button("Predict"):
    input_data = np.array([[age, stay, cost]])
    
    prediction = model.predict(input_data)[0]
    probability = model.predict_proba(input_data)[0]

    if prediction == 1:
        st.error(f"High Risk Patient ⚠️ (Confidence: {probability[1]*100:.2f}%)")
    else:
        st.success(f"Low Risk Patient ✅ (Confidence: {probability[0]*100:.2f}%)")
