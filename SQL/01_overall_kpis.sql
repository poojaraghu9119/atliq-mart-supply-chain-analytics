--THIS FILE CONTAINS THE SQL CODE AND RESULTS FOR THE OVERALL KEY PERFORMANCE INDICATORS.

--1) How many total orders are placed so far?
select count(distinct order_id) as 'total_orders' from fact_orders_aggregate;
-- 31729 orders have been placed so far.

--2) How many order lines have been placed so far?
select count(*) as 'total_order_lines' from fact_order_lines;
-- 57096 order lines have been placed so far.

--3) How many order lines are placed per order?
select order_id, count(*) as 'order_lines_per_order' from fact_order_lines group by order_id
order by 'order_lines_per_order' desc;


--4) How many orders have been delivered in-full, on time, and on time in full?
select sum(cast(on_time as float)) as 'Orders delivered on time', 
sum(cast(in_full as float)) as 'Orders delivered in full', 
sum(cast(otif as float)) as 'Orders delivered on time and in full' from fact_orders_aggregate;

--Orders delivered on time: 18730
--Orders delivered in full: 16747
--Orders delivered on time and in full: 9208

--5) What percentage of orders have been delivered in-full, on time, and on time in full?

select avg(cast(on_time as float))*100.0 as 'Orders delivered on time percentage', 
avg(cast(in_full as float))*100.0 as 'Orders delivered in full percentage', 
avg(cast(otif as float))*100.0 as 'Orders delivered on time and in full percentage' 
from fact_orders_aggregate;

--Orders delivered on time percentage: 59.031%
--Orders delivered in full percentage: 52.781%
--Orders delivered on time and in full percentage: 29.02%

--6) What is the average on-time target?
select * from dim_targets_orders;

select avg(ontime_target_percent) as 'Average On-Time Target',
avg(infull_target_percent) as 'Average In-Full Target',
avg(otif_target_percent) as 'Average OTIF Target'
from dim_targets_orders;
-- Average On-Time Target: 86%
-- Average In-Full Target: 76%
-- Average OTIF Target: 65%

--7) What is the Line Fill Rate for the orders?

select*from fact_order_lines;
select order_id, avg(cast(in_full as float)) as 'line_fill_rate' from fact_order_lines
group by order_id order by 'line_fill_rate' desc;

--8) What is the Volume Fill Rate for the orders?

select order_id, cast(sum(delivery_qty) as decimal (10, 2))/sum(order_qty)*100 as 'volume_fill_rate' from fact_order_lines
group by order_id;