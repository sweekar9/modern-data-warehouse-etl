-- Total sales KPIs
select
    count(*) as total_orders,
    sum(sales_amount) as total_sales,
    avg(sales_amount) as average_order_value
from gold.fact_sales
where order_status = 'Completed';


-- Sales by product category
select
    p.category,
    sum(f.sales_amount) as total_sales,
    count(*) as total_orders
from gold.fact_sales f
join gold.dim_products p
    on f.product_key = p.product_key
where f.order_status = 'Completed'
group by p.category
order by total_sales desc;


-- Sales by state
select
    c.state,
    sum(f.sales_amount) as total_sales,
    count(*) as total_orders
from gold.fact_sales f
join gold.dim_customers c
    on f.customer_key = c.customer_key
where f.order_status = 'Completed'
group by c.state
order by total_sales desc;


-- Top customers
select
    c.customer_name,
    c.city,
    c.state,
    sum(f.sales_amount) as total_sales
from gold.fact_sales f
join gold.dim_customers c
    on f.customer_key = c.customer_key
where f.order_status = 'Completed'
group by c.customer_name, c.city, c.state
order by total_sales desc;