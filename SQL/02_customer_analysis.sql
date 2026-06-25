
--1) How many customers are there for AtliqMart right now?
select count(distinct customer_name) as 'Total_customers' from dim_customers;
--There are 15 customers in total.

--2) Who are the customers?
select distinct customer_name from dim_customers;
--The customers are Acclaimed Stores, Atlas Stores, Chiptec Stores, Coolblue, Elite Mart, Expert Mart,
--Expression Stores, Info Stores, Logic Stores, Lotus Mart, Propel Mart, Rel Fresh, Sorefoz Mart,
--Vijay Stores, and Viveks Stores.

--3) How many branches are there for each customer?
select customer_name, count(distinct customer_id) as 'Number_of_branches' from dim_customers
group by customer_name
order by 'Number_of_branches' desc;
--Acclaimed Stores, Lotus Mart, Propel Mart, Rel Fresh, and Vijay Stores have 3 branches each,
--and the rest of the customers have 2 branches each.
--Each customer has branches in different cities. So each branch gets a unique customer_id.

--4) Which customer has the most orders?
with cte as (
select fc.*, dc.customer_name, dc.city from fact_orders_aggregate fc left join dim_customers dc
on fc.customer_id = dc.customer_id)
select customer_name, count(order_id) as 'total_orders' from cte group by customer_name
order by total_orders desc;
--Lotus Mart has the most number of orders with 3550 orders placed so far, followed by Acclaimed Stores
--with 3510 orders. The customer with the lowest orders is Vivek Stores with 1633 orders.

--5) What percentage of orders have been delivered on-time, in full, and on time in full for each customer?
with cte as (
select fc.*, dc.customer_name, dc.city from fact_orders_aggregate fc left join dim_customers dc
on fc.customer_id = dc.customer_id)
select customer_name, count(order_id) as 'total_orders', avg(cast(on_time as float))*100.0 as 'percentage_of_on_time_orders',
avg(cast(in_full as float))*100.0 as 'percentage_of_in_full_orders', avg(cast(otif as float))*100.0 as 'percentage_of_on_time_in_full_orders' from cte 
group by customer_name
order by percentage_of_on_time_in_full_orders asc;
--Coolblue has the lowest on-time in full percentage of orders with 13.746%, followed by Acclaimed Stores
--with 15.47%. and Propel Mart has the highest on-time in full percentage of orders with 40.924 %.

--6) What percentage of orders have been delivered on-time, in full, and on time in full for each customer branch?
with cte as (
select fc.*, dc.customer_name, dc.city from fact_orders_aggregate fc left join dim_customers dc
on fc.customer_id = dc.customer_id)
select customer_name, city, count(order_id) as 'total_orders', avg(cast(on_time as float))*100.0 as 'percentage_of_on_time_orders',
avg(cast(in_full as float))*100.0 as 'percentage_of_in_full_orders', avg(cast(otif as float))*100.0 as 'percentage_of_on_time_in_full_orders' from cte 
group by customer_name, city
order by percentage_of_on_time_in_full_orders asc;
--Acclaimed Stores branch in Surat has the lowest on-time in full percentage of orders with 6.927%, 
--followed by Coolblue branch in Vadodara with 15.625%.
--Propel Mart in Vadodara branch has the highest on-time in full percentage of orders with 42.47%.

--7) What percentage of orders have been delivered on-time, in full, and on time in full in each city?
with cte as (
select fc.*, dc.customer_name, dc.city from fact_orders_aggregate fc left join dim_customers dc
on fc.customer_id = dc.customer_id)
select city, count(order_id) as 'total_orders', avg(cast(on_time as float))*100.0 as 'percentage_of_on_time_orders',
avg(cast(in_full as float))*100.0 as 'percentage_of_in_full_orders', avg(cast(otif as float))*100.0 as 'percentage_of_on_time_in_full_orders' from cte 
group by city
order by percentage_of_on_time_in_full_orders asc;
--Vadodara has the lowest percentage of on-time in full orders with 27.779%, 
--followed by Ahmedabad with 29.328% and then Surat with 30.07%.
--Ahmedabad has the highest number of orders (11061) and Surat has 9696 orders.

--8) How many orders have been placed each month?
select datename(month, order_placement_date) as "order_placement_month", count(order_id) as "number_of_orders"
from fact_orders_aggregate group by datename(month, order_placement_date);

select*from fact_orders_aggregate;

select*from dim_targets_orders;

--9) Comparing the performance vs target for each customer.
with cte as (
select customer_id, round(avg(cast(on_time as float))*100.0, 0) as 'ontime_delivery_percent',
round(avg(cast(in_full as float))*100.0, 0) as 'infull_delivery_percent',
round(avg(cast(otif as float))*100.0, 0) as 'otif_delivery_percent' from fact_orders_aggregate
group by customer_id)
select c.*, t.ontime_target_percent, t.infull_target_percent, t.otif_target_percent from cte c INNER JOIN
dim_targets_orders t on c.customer_id = t.customer_id;
