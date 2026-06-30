# Power BI Dashboard Plan

## Dashboard Purpose

The dashboard will help business users monitor retail sales performance, product performance, and customer trends.

## Data Source

Power BI will connect to the PostgreSQL Gold layer tables:

- `gold.fact_sales`
- `gold.dim_customers`
- `gold.dim_products`

## Page 1: Executive Overview

Recommended visuals:

- KPI card: Total Sales
- KPI card: Total Orders
- KPI card: Average Order Value
- KPI card: Returned Orders
- Line chart: Sales by Order Date
- Bar chart: Sales by Product Category
- Map or bar chart: Sales by State

## Page 2: Product Analytics

Recommended visuals:

- Bar chart: Top Products by Sales
- Bar chart: Sales by Category
- Table: Product, Category, Unit Price, Sales Amount
- KPI card: Best-Selling Product
- KPI card: Highest Revenue Category

## Page 3: Customer Analytics

Recommended visuals:

- Bar chart: Top Customers by Sales
- Bar chart: Sales by State
- Table: Customer Name, City, State, Total Sales
- KPI card: Total Customers
- KPI card: Returning Customers, future enhancement

## Suggested Power BI Measures

```DAX
Total Sales = SUM(fact_sales[sales_amount])

Total Orders = COUNT(fact_sales[order_id])

Average Order Value = DIVIDE([Total Sales], [Total Orders])

Returned Orders =
CALCULATE(
    COUNT(fact_sales[order_id]),
    fact_sales[order_status] = "Returned"
)
```

## Notes

The first version of the dashboard will focus on the Gold layer. Future improvements can include incremental refresh, date dimension filtering, and drill-through pages.
