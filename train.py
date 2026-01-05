import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
import joblib

# Load dataset
df = pd.read_excel("healthcare.xlsx")

# Select required columns
df = df[['Age', 'Duration of stay', 'TreatmentCost', 'OutcomeID']]

# Drop missing rows
df = df.dropna()

# Convert OutcomeID to binary risk
# Modify mapping if needed
df['Risk'] = df['OutcomeID'].apply(lambda x: 1 if x != 1 else 0)

# Features & target
X = df[['Age', 'Duration of stay', 'TreatmentCost']]
y = df['Risk']

print("Samples available:", len(df))

# Train-test split
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

# Train model
model = RandomForestClassifier(
    n_estimators=100,
    random_state=42
)

model.fit(X_train, y_train)

# Save model
joblib.dump(model, "risk_model.pkl")

print("✅ Healthcare Risk Model trained & saved successfully")
