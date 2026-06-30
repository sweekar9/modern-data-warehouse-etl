# Data Model Documentation

## Overview

The Gold layer uses a simple star schema for retail sales analytics.

A star schema has:

- Dimension tables that describe business entities
- Fact tables that store measurable business events

In this project:

- `gold.dim_customers` describes customers
- `gold.dim_products` describes products
- `gold.fact_sales` stores sales order events

## Star Schema

```text
              gold.dim_customers
                     |
                     |
gold.dim_products -- gold.fact_sales
```

## Dimension Tables

### gold.dim_customers

This table stores customer information.

Key columns:

- `customer_key`: surrogate primary key
- `customer_id`: original customer ID from source data
- `customer_name`: full customer name
- `email`: customer email
- `city`: customer city
- `state`: customer state
- `created_at`: customer creation date

### gold.dim_products

This table stores product information.

Key columns:

- `product_key`: surrogate primary key
- `product_id`: original product ID from source data
- `product_name`: product name
- `category`: product category
- `unit_price`: product price

## Fact Table

### gold.fact_sales

This table stores sales transactions.

Key columns:

- `sales_key`: surrogate primary key
- `order_id`: original order ID from source data
- `customer_key`: link to `gold.dim_customers`
- `product_key`: link to `gold.dim_products`
- `order_date`: date of the order
- `quantity`: number of units sold
- `unit_price`: price per unit
- `sales_amount`: calculated sales amount
- `payment_method`: payment type
- `order_status`: completed or returned

## Business Metrics Supported

This model supports metrics such as:

- Total sales
- Total orders
- Average order value
- Sales by product category
- Sales by customer location
- Top customers
- Returned orders
