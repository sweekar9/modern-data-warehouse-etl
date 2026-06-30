create table if not exists bronze.customers_raw (
    customer_id text,
    first_name text,
    last_name text,
    email text,
    city text,
    state text,
    created_at text,
    source_file text,
    loaded_at timestamp default current_timestamp
);

create table if not exists bronze.products_raw (
    product_id text,
    product_name text,
    category text,
    unit_price text,
    source_file text,
    loaded_at timestamp default current_timestamp
);

create table if not exists bronze.orders_raw (
    order_id text,
    customer_id text,
    product_id text,
    order_date text,
    quantity text,
    payment_method text,
    order_status text,
    source_file text,
    loaded_at timestamp default current_timestamp
);