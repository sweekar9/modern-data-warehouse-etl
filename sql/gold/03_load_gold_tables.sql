insert into gold.dim_customers (
    customer_id,
    customer_name,
    email,
    city,
    state,
    created_at
)
select
    customer_id,
    first_name || ' ' || last_name as customer_name,
    email,
    city,
    state,
    created_at
from silver.customers
on conflict (customer_id) do nothing;


insert into gold.dim_products (
    product_id,
    product_name,
    category,
    unit_price
)
select
    product_id,
    product_name,
    category,
    unit_price
from silver.products
on conflict (product_id) do nothing;


insert into gold.fact_sales (
    order_id,
    customer_key,
    product_key,
    order_date,
    quantity,
    unit_price,
    sales_amount,
    payment_method,
    order_status
)
select
    o.order_id,
    c.customer_key,
    p.product_key,
    o.order_date,
    o.quantity,
    p.unit_price,
    o.quantity * p.unit_price as sales_amount,
    o.payment_method,
    o.order_status
from silver.orders o
join gold.dim_customers c
    on o.customer_id = c.customer_id
join gold.dim_products p
    on o.product_id = p.product_id
on conflict (order_id) do nothing;