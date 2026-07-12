import streamlit as st
import pandas as pd
import joblib

st.set_page_config(
    page_title="Customer Churn Prediction",
    page_icon="📉",
    layout="wide"
)

st.sidebar.title("About")

st.sidebar.info("""
### Customer Churn Prediction

This application predicts whether a customer is likely to leave a telecom company using a Machine Learning model.

**Model**
- Logistic Regression

**ROC-AUC**
- 0.835

**Built With**
- Python
- Scikit-Learn
- Streamlit
- Pandas
""")

st.title("📉 Customer Churn Prediction")

st.write(
    "Predict whether a customer is likely to churn using a Machine Learning model."
)

pipeline = joblib.load(
    "models/customer_churn_pipeline.pkl"
)

col1, col2 = st.columns(2)

with col1:

    gender = st.selectbox(
        "Gender",
        ["Male", "Female"]
    )

    SeniorCitizen = st.selectbox(
        "Senior Citizen",
        [0,1]
    )

    Partner = st.selectbox(
        "Partner",
        ["Yes","No"]
    )

    Dependents = st.selectbox(
        "Dependents",
        ["Yes","No"]
    )

    tenure = st.slider(
        "Tenure (Months)",
        0,
        72,
        12
    )

    PhoneService = st.selectbox(
        "Phone Service",
        ["Yes","No"]
    )

    MultipleLines = st.selectbox(
        "Multiple Lines",
        ["Yes","No","No phone service"]
    )
    
with col2:

    InternetService = st.selectbox(
        "Internet Service",
        ["DSL","Fiber optic","No"]
    )

    OnlineSecurity = st.selectbox(
        "Online Security",
        ["Yes","No","No internet service"]
    )

    OnlineBackup = st.selectbox(
        "Online Backup",
        ["Yes","No","No internet service"]
    )

    DeviceProtection = st.selectbox(
        "Device Protection",
        ["Yes","No","No internet service"]
    )

    TechSupport = st.selectbox(
        "Tech Support",
        ["Yes","No","No internet service"]
    )

    StreamingTV = st.selectbox(
        "Streaming TV",
        ["Yes","No","No internet service"]
    )

    StreamingMovies = st.selectbox(
        "Streaming Movies",
        ["Yes","No","No internet service"]
    )
    
    Contract = st.selectbox(
        "Contract",
        [
            "Month-to-month",
            "One year",
            "Two year"
        ]
    )

    PaperlessBilling = st.selectbox(
        "Paperless Billing",
        [
            "Yes",
            "No"
        ]
    )

    PaymentMethod = st.selectbox(
        "Payment Method",
        [
            "Electronic check",
            "Mailed check",
            "Bank transfer (automatic)",
            "Credit card (automatic)"
        ]
    )

    MonthlyCharges = st.number_input(
        "Monthly Charges",
        min_value=0.0,
        value=70.0
    )

    TotalCharges = st.number_input(
        "Total Charges",
        min_value=0.0,
        value=1000.0
    )

predict = st.button(
    "Predict Churn"
)

if predict:

    input_data = pd.DataFrame({

        "gender":[gender],

        "SeniorCitizen":[SeniorCitizen],

        "Partner":[Partner],

        "Dependents":[Dependents],

        "tenure":[tenure],

        "PhoneService":[PhoneService],

        "MultipleLines":[MultipleLines],

        "InternetService":[InternetService],

        "OnlineSecurity":[OnlineSecurity],

        "OnlineBackup":[OnlineBackup],

        "DeviceProtection":[DeviceProtection],

        "TechSupport":[TechSupport],

        "StreamingTV":[StreamingTV],

        "StreamingMovies":[StreamingMovies],

        "Contract":[Contract],

        "PaperlessBilling":[PaperlessBilling],

        "PaymentMethod":[PaymentMethod],

        "MonthlyCharges":[MonthlyCharges],

        "TotalCharges":[TotalCharges]
    })
    
    prediction = pipeline.predict(input_data)[0]

    probability = pipeline.predict_proba(input_data)[0][1]
    
    st.divider()

    st.subheader("Prediction Result")
    
    if prediction == 1:

        st.error("⚠️ Customer is likely to churn.")
        
        st.markdown("""
    ### Recommended Business Actions
    
    - Offer a retention discount
    - Contact the customer within 7 days
    - Recommend an annual contract
    - Provide premium customer support
    """)

    else:

        st.success("✅ Customer is likely to stay.")
        
        st.markdown("""
    ### Recommended Business Actions
    
    - Continue regular engagement
    - Offer loyalty rewards
    - Recommend additional services
    """)
        
    st.subheader("Churn Probability")

    st.progress(float(probability))

    st.write(f"**{probability*100:.2f}%**")
    
    if probability < 0.30:
        st.success("🟢 Low Risk")
    
    elif probability < 0.70:
        st.warning("🟡 Medium Risk")
        
    else:
        st.error("🔴 High Risk")

st.subheader("Customer Summary")

st.write(f"""
- **Contract:** {Contract}
- **Internet Service:** {InternetService}
- **Tenure:** {tenure} months
- **Monthly Charges:** ${MonthlyCharges:.2f}
""")
        
st.divider()

st.caption(
    "Built by Vishal Miri | NIT Trichy | Machine Learning Project"
)