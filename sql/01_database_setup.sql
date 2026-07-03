/*
Project: Olist Brazilian E-Commerce Analysis
Author: Pranavya Ponna

Description:
Creates the Olist database, tables, and imports all CSV datasets.
*/

create database olist;
use olist;

create table customers (
customer_id varchar(50) primary key,
customer_unique_id varchar(50),
customer_zip_code_prefix int,
customer_city varchar(100),
customer_state varchar(10)
);

create table orders (
order_id varchar(50) primary key,
customer_id varchar(50),
order_status varchar(30),
order_purchase_timestamp datetime,
order_approved_at datetime,
order_delivered_carrier_date datetime,
order_delivered_customer_date datetime,
order_estimated_delivery_date datetime
);

create table order_items (
order_id varchar(50),
order_item_id int,
product_id varchar(50),
seller_id varchar(50),
shipping_limit_date datetime,
price decimal(10,2),
freight_value decimal(10,2)
);

create table order_payments (
order_id varchar(50),
payment_sequential int,
payment_type varchar(30),
payment_installments int,
payment_value decimal(10,2)
);

create table order_reviews (
review_id varchar(50),
order_id varchar(50),
review_score int,
review_comment_title varchar(100),
review_comment_message text,
review_creation_date datetime,
review_answer_timestamp datetime
);

create table products (
product_id varchar(50) primary key,
product_category_name varchar(100),
product_name_length int,
product_description_length int,
product_photos_qty int,
product_weight_g int,
product_length_cm int,
product_height_cm int,
product_width_cm int
);

create table sellers (
seller_id varchar(50) primary key,
seller_zip_code_prefix int,
seller_city varchar(100),
seller_state varchar(10)
);

load data local infile 'dataset/olist_customers_dataset.csv'
into table customers
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile 'dataset/olist_orders_dataset.csv'
into table olist.orders
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile 'dataset/olist_order_items_dataset.csv'
into table olist.order_items
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile 'dataset/olist_order_payments_dataset.csv'
into table olist.order_payments
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile 'dataset/olist_order_reviews_dataset.csv'
into table olist.order_reviews
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile 'dataset/olist_products_dataset.csv'
into table olist.products
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile 'dataset/olist_sellers_dataset.csv'
into table olist.sellers
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;