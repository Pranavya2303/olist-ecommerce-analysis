/*
Project: Olist Brazilian E-Commerce Analysis
Author: Pranavya Ponna

Description:
Performs data quality checks, duplicate detection, null validation,
and verifies dataset integrity before analysis.
*/

-- Dataset Row Count Validation

select 'customers' as table_name, count(*) as row_count from customers
union all
select 'orders', count(*) from orders
union all
select 'order_items', count(*) from order_items
union all
select 'order_payments', count(*) from order_payments
union all
select 'order_reviews', count(*) from order_reviews
union all
select 'products', count(*) from products
union all
select 'sellers', count(*) from sellers;

-- Checking nulls in orders
select
sum(case when order_id is null then 1 else 0 end) as null_order_id,
sum(case when customer_id is null then 1 else 0 end) as null_customer_id,
sum(case when order_status is null then 1 else 0 end) as null_status,
sum(case when order_purchase_timestamp is null then 1 else 0 end) as null_purchase,
sum(case when order_delivered_customer_date is null then 1 else 0 end) as null_delivery,
sum(case when order_estimated_delivery_date is null then 1 else 0 end) as null_estimated
from orders;

-- Checking nulls in order_items
select
Sum(case when order_id is null then 1 else 0 end) as null_order_id,
Sum(case when product_id is null then 1 else 0 end) as null_product_id,
Sum(case when price is null then 1 else 0 end) as null_price,
Sum(case when freight_value is null then 1 else 0 end) as null_freight
from order_items;

-- Duplicate Order IDs
select order_id, count(*) as duplicate_count
from orders
group by order_id
having count(*) > 1;

-- Duplicate Customer IDs
SELECT
customer_id,
COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Orders without matching customers
SELECT
COUNT(*) AS orphan_orders
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- DATA QUALITY VALIDATION
-- Order Status Distribution
select order_status, count(*) as count,
round(count(*) * 100.0 / (select count(*) from orders), 2) as percentage
from orders
group by order_status
order by count desc;

-- Check for zero or negative prices (Invalid Prices)
select count(*) as invalid_prices
from order_items
where price <= 0;

-- Checking price range
select
min(price) as min_price,
max(price) as max_price,
round(avg(price), 2) as avg_price
from order_items;

-- Review Score Distribution
select review_score, count(*) as total_reviews
from order_reviews
group by review_score
order by review_score;

-- Checking for invalid scores outside 1-5
SELECT COUNT(*) as invalid_scores
FROM order_reviews
WHERE review_score NOT BETWEEN 1 AND 5;

SELECT 
order_status,
COUNT(*) as total_orders,
SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) as missing_delivery
FROM orders
GROUP BY order_status;

-- Missing Product Categories
SELECT COUNT(*) as missing_category
FROM products
WHERE product_category_name IS NULL;

-- Orders with missing/invalid delivery dates
select count(*) as invalid_delivery_dates
from orders
where order_delivered_customer_date < order_purchase_timestamp;

-- Sample Invalid Records
select order_id, order_status, 
order_purchase_timestamp,
order_delivered_customer_date
from orders
where order_delivered_customer_date < order_purchase_timestamp
limit 5;

-- Final cleaning summary
select 'Total orders' as metric, count(*) as value from orders
union all
select 'Delivered orders', count(*) from orders where order_status = 'delivered'
union all
select 'Missing Delivery Dates', count(*) from orders where order_delivered_customer_date is null
union all
select 'Invalid delivery dates', count(*) from orders where order_delivered_customer_date < order_purchase_timestamp
union all
select 'Zero price items', count(*) from order_items where price <= 0
union all
select 'Invalid Review Scores', count(*) from order_reviews where review_score not between 1 and 5
union all
select 'Missing Product Categories', count(*) from products where product_category_name is null;