/*
Project: Olist Brazilian E-Commerce Analysis
Author: Pranavya Ponna

Description:
Business analysis queries answering key questions related to
revenue, sales, customer behavior, delivery performance,
and payment trends.
*/

-- Monthly Revenue Trend
-- Q1: How much revenue did we make each month?
select 
date_format(o.order_purchase_timestamp, '%Y-%m') as month,
round(sum(oi.price), 2) as total_revenue,
count(distinct o.order_id) as total_orders
from orders o
join order_items oi on o.order_id = oi.order_id
where o.order_status = 'delivered'
group by month
order by month;

-- Top Product Categories By Revenue
-- Q2: Which product category generates the most revenue?
select 
p.product_category_name as category,
round(sum(oi.price), 2) as total_revenue,
count(distinct oi.order_id) as total_orders
from order_items oi
join products p on oi.product_id = p.product_id	
group by p.product_category_name
order by total_revenue desc
limit 10;

-- Q3: Which states have the slowest delivery times?
select 
c.customer_state as state,
round(avg(datediff(
o.order_delivered_customer_date,
o.order_purchase_timestamp)), 1) as avg_delivery_days,
count(o.order_id) as total_orders
from orders o
join customers c on o.customer_id = c.customer_id
where o.order_delivered_customer_date is not null
group by c.customer_state
order by avg_delivery_days desc
limit 10;

-- Late Delivery Rate
-- Q4: What percentage of orders are delivered late?
select 
count(*) as total_delivered,
sum(case when order_delivered_customer_date > order_estimated_delivery_date 
then 1 else 0 end) as late_orders,
round(100.0 * sum(case when order_delivered_customer_date > order_estimated_delivery_date 
then 1 else 0 end) / count(*), 2) as late_delivery_percentage
from orders
where order_status = 'delivered';

-- Repeat Customer Analysis
-- Q5: How many customers placed more than one order?
select 
count(*) AS total_customers,
sum(case when order_count > 1 then 1 else 0 end) as repeat_customers,
round(100.0 * sum(case when order_count > 1 then 1 else 0 end) / count(*), 2) as repeat_rate_percentage
from (
select 
customer_unique_id,
count(o.order_id) as order_count
from customers c
join orders o on c.customer_id = o.customer_id
group by customer_unique_id) as customer_orders;

-- Top Sellers By Product Category
-- Q6: Who are the top sellers in each product category? (Window Function)
select 
seller_id,
product_category_name as category,
round(sum(price), 2) as revenue,
rank() over (
partition by product_category_name 
order by sum(price) desc) as rank_in_category
from order_items oi
join products p on oi.product_id = p.product_id
group by seller_id, product_category_name
order by category, rank_in_category
limit 20;

-- Late Deliveries vs Review Score
-- Q7: Do late deliveries result in lower customer reviews?
select 
r.review_score,
round(avg(datediff(
o.order_delivered_customer_date,
o.order_estimated_delivery_date)), 1) as avg_delay_days,
count(*) as total_reviews
from orders o
join order_reviews r on o.order_id = r.order_id
where o.order_delivered_customer_date is not null
and o.order_estimated_delivery_date is not null
group by r.review_score
order by r.review_score;