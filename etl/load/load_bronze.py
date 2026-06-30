import os

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text


load_dotenv()


DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")


if DB_PASSWORD:
    DATABASE_URL = f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
else:
    DATABASE_URL = f"postgresql://{DB_USER}@{DB_HOST}:{DB_PORT}/{DB_NAME}"


engine = create_engine(DATABASE_URL)

def clear_bronze_tables():
    
    with engine.begin() as connection:
        connection.execute(text("truncate table bronze.customers_raw restart identity;"))
        connection.execute(text("truncate table bronze.products_raw restart identity;"))
        connection.execute(text("truncate table bronze.orders_raw restart identity;"))

    print("Cleared Bronze raw tables")



def load_csv_to_bronze(file_path, table_name):
    df = pd.read_csv(file_path)

    df["source_file"] = os.path.basename(file_path)

    df.to_sql(
        table_name,
        engine,
        schema="bronze",
        if_exists="append",
        index=False,
    )

    print(f"Loaded {len(df)} rows into bronze.{table_name}")



clear_bronze_tables()

load_csv_to_bronze("data/sample/customers.csv", "customers_raw")
load_csv_to_bronze("data/sample/products.csv", "products_raw")
load_csv_to_bronze("data/sample/orders.csv", "orders_raw")