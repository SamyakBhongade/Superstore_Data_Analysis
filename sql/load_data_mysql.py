import pandas as pd
from sqlalchemy import create_engine, text
from urllib.parse import quote_plus

# ── MySQL credentials ─────────────────────────────────────────
MYSQL_USER     = "root"
MYSQL_PASSWORD = "Samyak@04"
MYSQL_HOST     = "localhost"
MYSQL_PORT     = 3306
MYSQL_DB       = "superstore"

# ── Path to cleaned CSV ───────────────────────────────────────
CSV_PATH = r"C:\Users\samya\Desktop\sales-dashboard-project\data\processed\superstore_cleaned.csv"

# ── Connection ────────────────────────────────────────────────
# quote_plus encodes '@' → '%40' so the URL parses correctly
engine = create_engine(
    f"mysql+pymysql://{MYSQL_USER}:{quote_plus(MYSQL_PASSWORD)}@{MYSQL_HOST}:{MYSQL_PORT}/{MYSQL_DB}"
)

print("Connected to MySQL")

# ── Load cleaned CSV ──────────────────────────────────────────
df = pd.read_csv(CSV_PATH)
print(f"Loaded CSV: {df.shape[0]:,} rows")

customers = df[[
    "Customer ID", "Customer Name", "Segment",
    "City", "State", "Postal Code", "Region", "Country"
]].drop_duplicates(subset="Customer ID").copy()
 
customers.columns = [
    "customer_id", "customer_name", "segment",
    "city", "state", "postal_code", "region", "country"
]

customers.to_sql("customers", engine, if_exists="replace", index=False)
print(f"Inserted {len(customers):,} customers")

# ── Insert: products ──────────────────────────────────────────
products = df[["Product ID", "Product Name", "Category", "Sub-Category"
            ]].drop_duplicates(subset="Product ID").copy()
 
products.columns = ["product_id", "product_name", "category", "sub_category"]

products.to_sql("products", engine, if_exists="replace", index=False)
print(f"Inserted {len(products):,} products")
 
# ── Insert: orders ────────────────────────────────────────────
orders = df[[
    "Order ID", "Order Date", "Ship Date", "Ship Mode",
    "Customer ID", "Product ID",
    "Sales", "Quantity", "Discount", "Profit",
    "Order Year", "Order Month", "Order Quarter",
    "Ship Days", "Profit Margin %", "Revenue Band"
]].copy()
 
orders.columns = [
    "order_id", "order_date", "ship_date", "ship_mode",
    "customer_id", "product_id",
    "sales", "quantity", "discount", "profit",
    "order_year", "order_month", "order_quarter",
    "ship_days", "profit_margin", "revenue_band"
]
 
orders.to_sql("orders", engine, if_exists="replace", index=False, chunksize=500)
print(f"Inserted {len(orders):,} order rows")
 
print("\nAll data loaded into MySQL successfully!")
print("   Now open MySQL Workbench and run the KPI queries.")