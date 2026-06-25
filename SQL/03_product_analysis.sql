
--1) How many products are there for AtliqMart right now?
select count(distinct product_name) as 'Total_products' from dim_products;
--There are 18 products in total.

--2) What are the products in each category?
select category, count(distinct product_name) as 'Number_of_products' from dim_products
group by category;

--3) Which product has the most order lines?
with cte as (
    select fol.*, dp.product_name, dp.category from fact_order_lines fol inner join dim_products dp
    on fol.product_id = dp.product_id)
select product_name, count(order_id) as 'no_of_order_lines' from cte
group by product_name
order by no_of_order_lines desc;

--4) What is the Line Fill Rate and VOFR of each order?
select*from fact_order_lines;
select order_id, sum(order_qty) as 'total_products_ordered', round(avg(cast(in_full as float))*100.0, 2) as "LIFR", 
round(sum(cast(delivery_qty as decimal(10, 2)))*100.0/sum(order_qty), 2) as "VOFR" 
from fact_order_lines group by order_id;

--5) What is the LIFR and VOFR for each product?
select product_id, avg(cast(in_full as float))*100.0 as 'LIFR' from fact_order_lines
group by product_id;

