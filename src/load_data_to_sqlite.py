import sqlite3
import pandas as pd

# Read cleaned dataset
df = pd.read_csv("data/processed/customer_churn_clean.csv")

# Connect/Create SQLite database
conn = sqlite3.connect("database/churn.db")

# Write table
df.to_sql(
    "customer_churn",
    conn,
    if_exists="replace",
    index=False
)

conn.close()

print("Database created successfully!")
print("Table: customer_churn")
print(f"Rows imported: {len(df)}")