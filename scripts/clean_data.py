"""Clean the raw e-commerce sales data and add month/year helper columns."""
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "data" / "raw" / "ecommerce_sales_raw.xlsx"
OUT = ROOT / "data" / "cleaned"
df = pd.read_excel(SRC)

# 1. Inspect
print(df.shape); df.info(); print(df.head())

# 2. Duplicates (full-row and by Order_ID)
print("Full duplicates:", df.duplicated().sum())
print("Duplicate Order_IDs:", df["Order_ID"].duplicated().sum())
df = df.drop_duplicates().drop_duplicates(subset="Order_ID", keep="first")

# 3. Missing values
print(df.isna().sum())
text_cols = df.select_dtypes(include=["object", "string"]).columns
df[text_cols] = df[text_cols].apply(lambda s: s.str.strip())          # trim spaces
for c in ["Product_Category","Product_Name","State","City","Payment_Mode"]:
    df[c] = df[c].str.title() if c != "Payment_Mode" else df[c]        # consistent case
df = df.dropna(subset=["Order_ID","Order_Date","Sales_Amount"])        # critical columns
df["Discount"] = df["Discount"].fillna(0)
df["Quantity"] = df["Quantity"].fillna(df["Quantity"].median())
df["Profit"]   = df["Profit"].fillna(0)

# 4. Correct data types
df["Order_Date"]   = pd.to_datetime(df["Order_Date"], errors="coerce")
df["Quantity"]     = pd.to_numeric(df["Quantity"], errors="coerce").astype(int)
df["Sales_Amount"] = pd.to_numeric(df["Sales_Amount"], errors="coerce")
df["Discount"]     = pd.to_numeric(df["Discount"], errors="coerce")
df["Profit"]       = pd.to_numeric(df["Profit"], errors="coerce")

# 5. Sanity checks
assert (df["Quantity"] > 0).all() and (df["Sales_Amount"] > 0).all()
assert df["Discount"].between(0, 1).all()
print("Date range:", df["Order_Date"].min().date(), "to", df["Order_Date"].max().date())

# 6. Helper columns for analysis / dashboard
df["Year"]       = df["Order_Date"].dt.year
df["Month_No"]   = df["Order_Date"].dt.month
df["Year_Month"] = df["Order_Date"].dt.to_period("M").astype(str)

# 7. Save
df.to_csv(OUT / "cleaned_ecommerce_sales.csv", index=False)
df.to_excel(OUT / "cleaned_ecommerce_sales.xlsx", index=False)
print("Saved", df.shape)