-- Total Trips -- 
select count(*) as total_trip
from yellow_taxi_data;

-- Total Revenue Generated -- 
select round(sum(total_amount),1) as Total_Revenue
from yellow_taxi_data;

-- Avg Fare anount per trip -- 

select round(avg(fare_amount),1) as Avg_Fare_amount
from yellow_taxi_data;

-- Payment Type Distribution -- 

select payment_type,
		count(*) as Total
from yellow_taxi_data
where payment_type in (1,2)
group  by payment_type;


-- Trips Per Day -- 

select tpep_pickup_datetime,
	count(*) as Total_Trips_per_Day
from yellow_taxi_data
group by tpep_pickup_datetime
order by Total_Trips_per_Day desc;

-- Revenue Per Day -- 

select round(sum(total_amount),0) as Total_Revenue,
		tpep_pickup_datetime
from yellow_taxi_data
group by tpep_pickup_datetime;

-- Avg Trip Distance Per Day -- 

select concat(round(avg(trip_distance),1)," Km") as Avg_Trip_Distance,
		tpep_pickup_datetime
from yellow_taxi_data
group by tpep_pickup_datetime;

-- Top 3 Pickup Locations -- 
select pulocationid,
		count(*) as Total
from yellow_taxi_data
group by PULocationID
order by total desc
limit 3;


-- Tip Behaviour ---

select*,
case when payment_type = 1 then "Card" else "Cash" end as PaymentType
from(
select concat(round(avg(tip_amount),1),"$") as tip_amount,
		payment_type 
from yellow_taxi_data
where payment_type in (1,2)
group by payment_type
) as ani;

-- Trips Per Borough -- 

select a.borough,
	count(*) as Total_Trips
from taxi_zone_lookup as a 
inner join yellow_taxi_data as b 
on a.locationid=b.pulocationid
group by a.borough;


-- Revenue By Borough -- 

select a.borough,
	concat(round(sum(b.total_amount),0),"$") as Total_Revenue
from taxi_zone_lookup as a 
inner join yellow_taxi_data as b 
on a.locationid=b.pulocationid
group by a.borough;



-- Short vs Long Trips -- 

select 
case when trip_distance<3 then "Short"
when trip_distance between 3 and 5 then "Medium"
else "Long"
end as Category,
count(*) as Total_Trips
from yellow_taxi_data
group by Category;




-- Suspicious Trips -- 

select trip_distance,
		total_amount
from yellow_taxi_data
where trip_distance<2 and 
total_amount>20;



-- Top Revenue Days -- 

select Day,
		total_revenue,
        rankk
from(
select*,
row_number() over(order by total_revenue desc) as Rankk
from (
select date(pickup_dt) as Day,
		round(sum(total_amount),0) as total_revenue
from yellow_taxi_data
group by date(pickup_dt) 
) as ani 
) as ani1;


-- Revenue Change Over Days -- 
with cte as(
select Total_revenue as Present_Day_Revenue,
		pickup_dt,
lag(total_revenue) over(order by pickup_dt asc) as Previous_Day
from(
select round(sum(total_amount),0) as Total_Revenue,
		pickup_dt
from yellow_taxi_data
group by pickup_dt
) as ani
)

select *,
(present_day_revenue-previous_day) as Difference
from cte;




-- Top zone per Borough -- 

with cte as (
select *,
row_number() over(partition by borough order by total_revenue desc) as rnkk
from(
select round(sum(a.total_amount),0)as total_revenue,
		b.borough,
        b.zone
from yellow_taxi_data as a 
inner join taxi_zone_lookup as b 
on a.pulocationid=b.locationid
group by b.borough, b.zone
) as ani
)

select Borough,
		zone,
        total_revenue
from cte
where rnkk=1;

