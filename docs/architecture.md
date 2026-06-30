# Architecture Documentation

## Overview

This project follows a layered modern data warehouse architecture using Bronze, Silver, and Gold layers.

The pipeline ingests retail source data from CSV files, loads it into raw Bronze tables, transforms it into cleaned Silver tables, and models it into Gold analytical tables for reporting and dashboarding.

## Data Flow

```text
CSV Source Files
        ↓
Python ETL Loader
        ↓
Bronze Raw Tables
        ↓
SQL Transformations
        ↓
Silver Clean Tables
        ↓
SQL Dimensional Modeling
        ↓
Gold Fact and Dimension Tables
        ↓
Analytics Queries / Power BI
```

## Bronze Layer

The Bronze layer stores raw source data from CSV files.

Tables:

- bronze.customers_raw
- bronze.products_raw
- bronze.orders_raw

Main purpose:

- Preserve raw source records
- Track source file name
- Track load timestamp
- Provide a replayable starting point for transformations

## Silver Layer

The Silver layer stores cleaned and standardized data.

Tables:

- silver.customers
- silver.products
- silver.orders

Main transformations:

- Convert IDs from text to integer
- Convert dates from text to date
- Convert prices and quantities to numeric types
- Trim text fields
- Normalize email addresses
- Remove duplicate records using primary keys

## Gold Layer

The Gold layer stores business-ready analytical data.

Tables:

- gold.dim_customers
- gold.dim_products
- gold.fact_sales

Main purpose:

- Support KPI reporting
- Support dashboard visuals
- Organize data into dimensions and facts
- Calculate sales metrics such as sales amount

## Data Quality Checks

The project includes SQL checks for:

- Duplicate customers
- Duplicate products
- Duplicate orders
- Orders without matching customers
- Orders without matching products
- Invalid quantities
- Invalid prices
- Missing customer emails
