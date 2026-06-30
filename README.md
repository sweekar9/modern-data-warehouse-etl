# Modern Data Warehouse & ETL Analytics Platform

## Project Overview

This project demonstrates an end-to-end modern data warehouse built for analytics and business intelligence.

The platform ingests data from multiple sources, stores raw data in a Bronze layer, cleans and standardizes it in a Silver layer, and produces business-ready Gold datasets for reporting and dashboards.

## Tech Stack

- PostgreSQL
- Python
- SQL
- Power BI
- Airflow optional
- dbt optional

## Architecture

```text
Data Sources
CSV Files | REST APIs | Relational Databases
        ↓
Bronze Layer
Raw ingested data
        ↓
Silver Layer
Cleaned and validated data
        ↓
Gold Layer
Business-ready analytics tables
        ↓
Power BI Dashboards
```

## Project Layers

### Bronze Layer

The Bronze layer stores raw source data exactly as it arrives from CSV files. Minimal transformation is applied in this layer so the original data can be audited and reprocessed if needed.

### Silver Layer

The Silver layer stores cleaned and standardized data. In this layer, text fields are trimmed, emails are normalized, duplicate records are handled, and columns are converted into proper data types such as integers, dates, and numeric values.

### Gold Layer

The Gold layer stores business-ready analytical tables. These tables are modeled as dimensions and facts so they can support reporting, dashboards, and KPI analysis.

## How to Run the Project

### 1. Create and activate a virtual environment

```bash
python3 -m venv venv
source venv/bin/activate
```

### 2. Install dependencies

```bash
pip install -r requirements.txt
```

### 3. Create the PostgreSQL database

```sql
create database retail_dw;
```

### 4. Create database schemas and tables

Run the SQL files in this order:

```text
sql/bronze/01_create_bronze_schema.sql
sql/bronze/02_create_bronze_tables.sql

sql/silver/01_create_silver_schema.sql
sql/silver/02_create_silver_tables.sql

sql/gold/01_create_gold_schema.sql
sql/gold/02_create_gold_tables.sql
```

### 5. Configure environment variables

Create a `.env` file:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=retail_dw
DB_USER=your_postgres_username
DB_PASSWORD=your_postgres_password
```

If PostgreSQL does not require a password, leave `DB_PASSWORD` empty.

### 6. Run the ETL pipeline

```bash
python etl/run_pipeline.py
```

## Key Features

- Bronze, Silver, and Gold warehouse architecture
- Python-based CSV ingestion
- PostgreSQL warehouse tables
- SQL transformations
- Star-schema style Gold layer
- Business KPI queries
- Data quality checks
- Repeatable ETL pipeline runner
