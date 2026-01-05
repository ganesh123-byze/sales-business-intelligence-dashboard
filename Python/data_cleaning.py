import pandas as pd
import csv

#Loading the dataset
df = pd.read_csv(r"C:\Users\Ganesh\OneDrive\Desktop\Projects\Sales_BI_Project\Data\Raw_Data\SuperStore_Sales_Dataset.csv")
print(df.head())

#Rename the bad column
df.rename(columns={"Row ID+O6G3A1:R6" : "Row_ID"},inplace=True)
print(df.columns)

#Drop uncessary columns
df.drop(columns=['ind1','ind2'],inplace=True)
print(df.columns)

#converts date
df['Order Date'] = pd.to_datetime(df['Order Date'],dayfirst = True)
df['Ship Date'] = pd.to_datetime(df['Ship Date'],dayfirst = True)
print(df.dtypes)


#handling the missing values
df['Returns'] = df['Returns'].fillna('No')

#Creating the New column
df['Profit_Margin'] = (df['Profit'] / df['Sales']) * 100

print(df.info())

df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace(" ", "_")
    .str.replace("-", "_")
)

# Ensure date format (extra safety)
df['order_date'] = pd.to_datetime(df['order_date']).dt.strftime('%Y-%m-%d')
df['ship_date'] = pd.to_datetime(df['ship_date']).dt.strftime('%Y-%m-%d')

# Export FINAL SQL-safe file
df.to_csv(
    "superstore_sql_ready.csv",
    index=False,
    quoting=csv.QUOTE_MINIMAL
)