create table if not exists silver.customers (
    customer_id integer primary key,
    first_name varchar(100),
    last_name varchar(100),
    email varchar(255),
    city varchar(100),
    state varchar(50),
    created_at date,
    loaded_at timestamp default current_timestamp
);

create table if not exists silver.products (
    product_id integer primary key,
    product_name varchar(255),
    category varchar(100),
    unit_price numeric(10, 2),
    loaded_at timestamp default current_timestamp
);

create table if not exists silver.orders (
    order_id integer primary key,
    customer_id integer,
    product_id integer,
    order_date date,
    quantity integer,
    payment_method varchar(50),
    order_status varchar(50),
    loaded_at timestamp default current_timestamp
);