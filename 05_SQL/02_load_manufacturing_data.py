# Run this code in any Python IDE
# Fist run this in terminal "pip install pandas sqlalchemy pymysql openpyxl"

import pandas as pd
from sqlalchemy import create_engine

# Change "pass" to your MySQL password
engine = create_engine("mysql+pymysql://root:5269@localhost/manufacturing_db")

# List of sheet names (must match both Excel sheet names and MySQL table names)
sheets = ["dim_Customer", "dim_Buyer", "dim_Date", "dim_Employee", "dim_Item", "dim_Machine", "dim_Operation", "dim_Department", "fact_Production"]

# Change the path below to your actual Excel file location
xl = pd.read_excel(r"E:\Projects\manufacturing-analytics\02_Clean_Data\clean_data_manufacturing_analytics.xlsx", sheet_name=None)

for sheet in sheets:
    xl[sheet].to_sql(sheet, con=engine, if_exists="append", index=False)
    print(f"{sheet} loaded")

print("All sheets loaded successfully!")