--1) On time, In full, and OTIF % for the orders on a daily basis.
select order_placement_date, count(order_id) as 'total_number_of_orders', 
round(avg(cast(on_time as float))*100.0, 2) as 'percent_orders_delivered_on_time',
round(avg(cast(in_full as float))*100.0, 2) as 'percent_orders_delivered_in_full',
round(avg(cast(otif as float))*100.0, 2) as 'percent_orders_delivered_on_time_and_in_full'
from fact_orders_aggregate
group by order_placement_date;

--2) On time, In full, and OTIF % of the orders split by cities.
select dc.city, round(avg(cast(fog.on_time as float))*100.0, 2) as 'percent_orders_delivered_on_time',
round(avg(cast(fog.in_full as float))*100.0, 2) as 'percent_orders_delivered_in_full',
round(avg(cast(fog.otif as float))*100.0, 2) as 'percent_orders_delivered_on_time_and_in_full'
from dim_customers dc inner join fact_orders_aggregate fog on dc.customer_id = fog.customer_id
group by city;
--Surat has the highest number of orders delivered on time  and Ahmedabad has the highest number of orders
--delivered in full.

--3) On time, In full, and OTIF % of the orders split by customer names and customer ids.
select customer_id, round(avg(cast(on_time as float))*100.0, 2) as 'percent_orders_delivered_on_time',
round(avg(cast(in_full as float))*100.0, 2) as 'percent_orders_delivered_in_full',
round(avg(cast(otif as float))*100.0, 2) as 'percent_orders_delivered_on_time_and_in_full' 
from fact_orders_aggregate
group by customer_id;

--4) On time, In full, and OTIF % with respect to their targets in the metrics.
with cte as (
select customer_id, round(avg(cast(on_time as float))*100.0, 0) as 'ontime_delivery_percent',
round(avg(cast(in_full as float))*100.0, 0) as 'infull_delivery_percent',
round(avg(cast(otif as float))*100.0, 0) as 'otif_delivery_percent' from fact_orders_aggregate
group by customer_id),
cte2 as (
select c.*, t.ontime_target_percent, t.infull_target_percent, t.otif_target_percent, 
(t.ontime_target_percent - c.ontime_delivery_percent) as 'ontime_gap',
(t.infull_target_percent - c.infull_delivery_percent) as 'infull_gap',
(t.otif_target_percent - c.otif_delivery_percent) as 'otif_gap' from cte c INNER JOIN
dim_targets_orders t on c.customer_id = t.customer_id)


--5) Finding the customers where the ontime, infull, and otif gaps are greater than 30 as they indicate 
--poor performance of the company.
select*from cte2 where ontime_gap > 30 or infull_gap > 30 or otif_gap > 30;
--Out of 35 customers, 24 customers have a gap greater than 30% in their ontime, infull, and otif deliveries.

--6) City level ontime, infull, and otif performance of the company.
select*from dim_customers;
select*from fact_orders_aggregate;
select*from dim_targets_orders;
with delivery_pct as (
select c.city, round(avg(cast(fog.on_time as float))*100.0, 0) as 'ontime_delivery_percent', 
round(avg(cast(fog.in_full as float))*100.0, 0) as 'infull_delivery_percent',
round(avg(cast(fog.otif as float))*100.0, 0) as 'otif_delivery_percent' from dim_customers c INNER JOIN
fact_orders_aggregate fog on c.customer_id = fog.customer_id
group by city),
target_pct as (select c.city, round(avg(cast(t.ontime_target_percent as float)), 0) as 'ontime_target_percent', 
round(avg(cast(t.infull_target_percent as float)), 0) as 'infull_target_percent',
round(avg(cast(t.otif_target_percent as float)), 0) as 'otif_target_percent' 
from dim_customers c inner join dim_targets_orders t on c.customer_id = t.customer_id group by city)
select dp.*, tp.ontime_target_percent, tp.infull_target_percent, otif_target_percent,
(tp.ontime_target_percent - dp.ontime_delivery_percent) as 'ontime_gap',
(tp.infull_target_percent - dp.infull_delivery_percent) as 'infull_gap',
(tp.otif_target_percent - dp.otif_delivery_percent) as 'otif_gap'
from delivery_pct dp inner join target_pct tp on dp.city = tp.city;
--Ontime delivery gap and otif delivery gap is greater than 25% for all 3 cities.

--7) LIFR and VOFR for products.
select*from fact_order_lines;
select p.product_name, round(avg(cast(fol.in_full as float))*100.0, 2) as 'LIFR',
round(sum(cast(fol.delivery_qty as decimal(10, 2)))*100.0/sum(fol.order_qty), 2) as 'VOFR' FROM
dim_products p inner join fact_order_lines fol on p.product_id = fol.product_id
group by product_name;

--8) Month-wise on_time, in_full, and otif percent vs targets.
select*from dim_targets_orders;
select*from fact_orders_aggregate;
with cte as (
select datename(month, order_placement_date) as 'order_placement_month', 
round(avg(cast(on_time as float))*100.0, 2) as 'ontime_delivery_average',
round(avg(cast(in_full as float))*100.0, 2) as 'infull_delivery_average',
round(avg(cast(otif as float))*100.0, 2) as 'otif_delivery_average'
from fact_orders_aggregate group by datename(month, order_placement_date)),
cte2 as (
    select datename(month, fog.order_placement_date) as 'order_placement_month',
    round(avg(t.ontime_target_percent), 2) as 'ontime_target_average',
    round(avg(t.infull_target_percent), 2) as 'infull_delivery_average',
    round(avg(t.otif_target_percent), 2) as 'otif_delivery_average'
    from fact_orders_aggregate fog inner join dim_targets_orders t on fog.customer_id = t.customer_id
    group by datename(month, fog.order_placement_date)
)
select c1.*, c2.ontime_target_average, c2.infull_delivery_average, c2.otif_delivery_average from cte c1
inner join cte2 c2 on c1.order_placement_month = c2.order_placement_month;