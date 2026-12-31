create database ev_market

create table ev_market_2026(
brand char(50) not null,
model varchar(100) not null,
year int(20) ,
variant char(50),
price_usd int(50),
charging_speed_kw int(50),
acceleration_0_60_mph int(50),
top_speed_mph int(50),
horsepower int(50),
torque_nm int(50),
drive_type char(20),
seating_capacity int(20),
body_type char(50),
cargo_volume_cubic_ft float(100),
weight_kg int
)

select * from ev_market_2026


-- 1. Which 10 brands have the highest total annual sales?

SELECT brand,
       SUM(annual_sales_units) AS total_sales
FROM ev_market_2026
GROUP BY brand
ORDER BY total_sales DESC
LIMIT 10;

-- 2. Which brand has the highest average vehicle price?

SELECT brand,
       AVG(price_usd) AS average_price
FROM ev_market_2026
GROUP BY brand
ORDER BY average_price DESC
LIMIT 1;

-- 4. Which EV has the longest driving range?

SELECT brand, model, range_miles
FROM ev_market_2026
ORDER BY range_miles DESC
LIMIT 1;

-- 4. Which vehicles offer the best range per kWh?
WITH best_range AS (
    SELECT market,
           SUM(annual_sales_units) AS total_sales,
           DENSE_RANK() OVER (
               ORDER BY SUM(annual_sales_units) DESC
           ) AS sales_rank
    FROM ev_market_2026
    GROUP BY market_segment
)
SELECT *
FROM ranked_segments
WHERE sales_rank = 1;

-- 5. Which market segment has the highest total sales?

WITH ranked_segments AS (
    SELECT market_segment,
           SUM(annual_sales_units) AS total_sales,
           DENSE_RANK() OVER (
               ORDER BY SUM(annual_sales_units) DESC
           ) AS sales_rank
    FROM ev_market_2026
    GROUP BY market_segment
)
SELECT *
FROM ranked_segments
WHERE sales_rank = 1;


-- 6. Does a higher battery capacity generally mean a longer range?

SELECT
    ROUND(
        CORR(battery_capacity_kwh, range_miles)::NUMERIC,
        3
    ) AS battery_range_correlation
FROM ev_market_2026
WHERE battery_capacity_kwh IS NOT NULL
  AND range_miles IS NOT NULL;
(-- Correlation	Interpretation
-- +0.7 to +1.0	Strong positive relationship
-- +0.3 to +0.7	Moderate positive relationship
-- 0 to +0.3	Weak positive relationship
-- 0	No linear relationship
-- Negative value	Negative relationship)
  
-- 7. Which country has the most EV models?
select count(model) as country_has_most_ev , country_of_origin
from ev_market_2026
group by country_of_origin 
order by count(model) desc


-- 8. Which model  have high customer ratings?

with ranked as(
select brand, model , customer_rating,
dense_rank() over (ORDER BY customer_rating desc) as rating_rank
from ev_market_2026)

select brand, model , customer_rating
from ranked 
where rating_rank=1

-- 9. Which drive type is most common?
select body_type,sum(annual_sales_units) as total_sales
from ev_market_2026
group by body_type
order by total_sales desc


-- 10. Which EVs combine high range and fast charging?			   
SELECT
    brand,
    model,
    ROUND(
        AVG(
            (range_miles::NUMERIC / battery_capacity_kwh)
            * charging_speed_kw
        ), 2
    ) AS estimated_miles_added_per_hour

FROM ev_market_2026
WHERE battery_capacity_kwh > 0
  AND range_miles > 0
  AND charging_speed_kw > 0

GROUP BY brand, model
ORDER BY estimated_miles_added_per_hour DESC;
