/*
Project: Olist Brazilian E-Commerce Analysis
Author: Pranavya Ponna

Description:
Performs RFM (Recency, Frequency, Monetary) analysis to identify
high-value customer segments and support customer analytics.
*/

-- Customer Dimension Table
-- Creates a unique customer table for customer analytics.
create table u_customers as
select distinct customer_unique_id
from customers;

-- Validate customer dimension
select
count(*) AS TotalRows,
count(distinct customer_unique_id) as UniqueCustomers
from u_customers;

-- RFM Analysis Table
-- Recency, Frequency, and Monetary values for each unique customer.

create table rfm_analysis as
select c.customer_unique_id,
datediff('2018-09-01', max(o.order_purchase_timestamp)) as Recency,
count(distinct o.order_id) as Frequency,
rount(sum(oi.price),2) as Monetary
from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
where o.order_status = 'delivered'
group by c.customer_unique_id;

-- Validate RFM Table
select * from rfm_analysis
limit 10;

-- Most Valuable Customers
-- Q Who are the highest-value customers based on Monetary value?
select *
from rfm_analysis
order by Monetary desc
limit 20;