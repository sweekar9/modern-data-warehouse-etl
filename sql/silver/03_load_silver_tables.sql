insert into silver.customers (
    customer_id,
    first_name,
    last_name,
    email,
    city,
    state,
    created_at
)
select distinct
    customer_id::integer,
    trim(first_name),
    trim(last_name),
    lower(trim(email)),
    trim(city),
    upper(trim(state)),
    created_at::date
from bronze.customers_raw
where customer_id is not null
on conflict (customer_id) do nothing;


insert into silver.products (
    product_id,
    product_name,
    category,
    unit_price
)
select distinct
    product_id::integer,
    trim(product_name),
    trim(category),
    unit_price::numeric(10, 2)
from bronze.products_raw
where product_id is not null
on conflict (product_id) do nothing;


insert into silver.orders (
    order_id,
    customer_id,
    product_id,
    order_date,
    quantity,
    payment_method,
    order_status
)
select distinct
    order_id::integer,
    customer_id::integer,
    product_id::integer,
    order_date::date,
    quantity::integer,
    trim(payment_method),
    trim(order_status)
from bronze.orders_raw
where order_id is not null
on conflict (order_id) do nothing;