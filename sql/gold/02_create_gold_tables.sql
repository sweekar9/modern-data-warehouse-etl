create table if not exists gold.dim_customers (
    customer_key serial primary key,
    customer_id integer unique,
    customer_name varchar(255),
    email varchar(255),
    city varchar(100),
    state varchar(50),
    created_at date
);

create table if not exists gold.dim_products (
    product_key serial primary key,
    product_id integer unique,
    product_name varchar(255),
    category varchar(100),
    unit_price numeric(10, 2)
);

create table if not exists gold.fact_sales (
    sales_key serial primary key,
    order_id integer unique,
    customer_key integer references gold.dim_customers(customer_key),
    product_key integer references gold.dim_products(product_key),
    order_date date,
    quantity integer,
    unit_price numeric(10, 2),
    sales_amount numeric(12, 2),
    payment_method varchar(50),
    order_status varchar(50)
);