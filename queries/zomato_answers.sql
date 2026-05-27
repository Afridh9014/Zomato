USE ZOMATO;
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM deliveries;
SELECT * FROM restaurants;
SELECT * FROM riders;

--CHECKING NULL VALUES
     SELECT COUNT(*) FROM customers
     WHERE 
	 customer_name IS NULL OR reg_date IS NULL


      SELECT COUNT(*) FROM restaurants
      WHERE 
	  restaurant_name IS NULL OR city IS NULL OR opening_hours IS NULL

      SELECT COUNT(*) FROM orders
      WHERE order_item IS NULL OR order_date IS NULL OR
	  order_time IS NULL OR order_status IS NULL OR total_amount IS NULL;



	  DELETE FROM orders
      WHERE order_item IS NULL OR order_date IS NULL OR order_time IS NULL OR order_status IS NULL OR total_amount IS NULL





--Q1. Top 5 Most Frequently Ordered Dishes    
--Question:Write a query to find the top 5 most frequently ordered dishes by the customer "Arjun Mehta" in the last 1 year.

SELECT TOP 5 O.order_item,  count(*)AS num_orderd FROM customers C
JOIN orders O
ON 
C.customer_id=O.customer_id
WHERE customer_name='Arjun Mehta'AND order_date >=DATEADD(YEAR,-3,GETDATE())
GROUP BY order_item
ORDER BY  count(*) DESC 

--2.Identify the time slots during which the most orders are placed, based on 2-hour intervals.
SELECT * FROM orders;
SELECT
    CASE
        WHEN DATEPART(HOUR , order_time) BETWEEN 0 AND 1 THEN '00:00 - 02:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 2 AND 3 THEN '02:00 - 04:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 4 AND 5 THEN '04:00 - 06:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 6 AND 7 THEN '06:00 - 08:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 8 AND 9 THEN '08:00 - 10:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 10 AND 11 THEN '10:00 - 12:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 12 AND 13 THEN '12:00 - 14:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 14 AND 15 THEN '14:00 - 16:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 16 AND 17 THEN '16:00 - 18:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 18 AND 19 THEN '18:00 - 20:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 20 AND 21 THEN '20:00 - 22:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 22 AND 23 THEN '22:00 - 00:00'
    END AS time_slot,
    COUNT(order_id) AS order_count
FROM Orders
GROUP BY 
   CASE
        WHEN DATEPART(HOUR , order_time) BETWEEN 0 AND 1 THEN '00:00 - 02:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 2 AND 3 THEN '02:00 - 04:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 4 AND 5 THEN '04:00 - 06:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 6 AND 7 THEN '06:00 - 08:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 8 AND 9 THEN '08:00 - 10:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 10 AND 11 THEN '10:00 - 12:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 12 AND 13 THEN '12:00 - 14:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 14 AND 15 THEN '14:00 - 16:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 16 AND 17 THEN '16:00 - 18:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 18 AND 19 THEN '18:00 - 20:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 20 AND 21 THEN '20:00 - 22:00'
        WHEN DATEPART(HOUR , order_time) BETWEEN 22 AND 23 THEN '22:00 - 00:00'
    END 
ORDER BY order_count DESC;


--3.Q3. Order Value Analysis(RIGHT)
--Question:Find the average order value (AOV) per customer who has placed more than 750 orders.
--Return: customer_name, aov (average order value).
SELECT C.customer_name,AVG(O.total_amount) AS aov
FROM customers C
JOIN orders O
ON
C.customer_id=O.customer_id
GROUP BY C.customer_name
HAVING COUNT(order_item)>750


--4.Q4. High-Value Customers(RIGHT)
--Question:List the customers who have spent more than 100K in total on food orders.
--Return: customer_name, customer_id.

SELECT C.customer_name,O.customer_id,SUM(O.total_amount) AS spent_amount FROM customers C
JOIN orders O
ON 
C.customer_id=O.customer_id
GROUP BY C.customer_name,O.customer_id
HAVING SUM(O.total_amount)>100000


--5.Q5. Orders Without Delivery
--Question:Write a query to find orders that were placed but not delivered.
--Return: restaurant_name, city, and the number of not delivered orders.

SELECT R.restaurant_name,R.city,COUNT(o.order_id) as num_of_notdeliverd_orders FROM restaurants R
JOIN orders O
ON
R.restaurant_id=O.restaurant_id
WHERE order_id IN(SELECT O.order_id FROM orders O
                  join deliveries D 
                  ON
                  O.order_id=D.order_id
                  WHERE  delivery_status='Not Delivered' 
                  )
GROUP BY R.restaurant_name,R.city
ORDER BY COUNT(o.order_id) DESC;


--6.Q6. Restaurant Revenue Ranking
--Question:Rank restaurants by their total revenue from the last year.
--Return: restaurant_name, total_revenue, and their rank within their city

SELECT R.restaurant_name,
SUM(O.total_amount) AS total_revenue,
DENSE_RANK()OVER ( ORDER BY SUM(O.total_amount) DESC ) AS RANK FROM orders O
JOIN restaurants R
ON
O.restaurant_id=R.restaurant_id
WHERE O.order_date >= DATEADD(YEAR,-3,GETDATE())
GROUP BY R.restaurant_name; 



--7.Q7. Most Popular Dish by City
--Question:Identify the most popular dish in each city based on the number of orders.
SELECT * FROM
            (SELECT R.city,                                                                     
            O.order_item AS Dish,
            COUNT(O.order_item) AS total_orders,
            RANK()OVER(PARTITION BY  R.city   ORDER BY  COUNT(O.order_item) DESC)AS rank
            FROM orders O
            join restaurants R
            ON 
            O.restaurant_id=R.restaurant_id
            GROUP BY R.city,O.order_item
           )AS t
WHERE rank=1




--8.Question:Find customers who haven’t placed an order in 2024 but did in 2023.

SELECT DISTINCT C.customer_id ,O.order_date FROM customers C
JOIN 
orders O
ON 
C.customer_id=O.customer_id
WHERE DATEPART(YEAR,O.order_date)=2023
and C.customer_id NOT IN (
                          SELECT customer_id  FROM orders 
                          WHERE  DATEPART(YEAR,order_date)=2024
                          )




-- Q.9 Cancellation Rate Comparison: 
-- Calculate and compare the order cancellation rate for each restaurant between the  current year and the previous year.

WITH cancel_ratio_23 AS (
    SELECT 
        o.restaurant_id,
        COUNT(o.order_id) AS total_orders,
        COUNT(CASE WHEN d.delivery_id IS NULL THEN 1 END) AS not_delivered
    FROM orders AS o
    LEFT JOIN deliveries AS d
    ON o.order_id = d.order_id
    WHERE DATEPART(YEAR , o.order_date) = 2023
    GROUP BY o.restaurant_id
),
cancel_ratio_24 AS (
    SELECT 
        o.restaurant_id,
        COUNT(o.order_id) AS total_orders,
        COUNT(CASE WHEN d.delivery_id IS NULL THEN 1 END) AS not_delivered
    FROM orders AS o
    LEFT JOIN deliveries AS d
    ON o.order_id = d.order_id
    WHERE DATEPART(YEAR , o.order_date) = 2024
    GROUP BY o.restaurant_id
),
last_year_data AS (
    SELECT 
        restaurant_id,
        total_orders,
        not_delivered,
        ROUND(CAST(not_delivered AS numeric(10,2))/ CAST(total_orders AS numeric(10,1)) * 100, 1) AS cancel_ratio
    FROM cancel_ratio_23
),
current_year_data AS (
    SELECT 
        restaurant_id,
        total_orders,
        not_delivered,
        ROUND(CAST(not_delivered AS numeric(10,2)) / CAST(total_orders AS numeric(10,1)) * 100, 1) AS cancel_ratio
    FROM cancel_ratio_24
)

SELECT 
    c.restaurant_id AS restaurant_id,
    c.cancel_ratio AS current_year_cancel_ratio,
    l.cancel_ratio AS last_year_cancel_ratio
FROM current_year_data AS c
JOIN last_year_data AS l
ON c.restaurant_id = l.restaurant_id
ORDER BY restaurant_id asc;



-- Q.10 Rider Average Delivery Time: 
-- Determine each rider's average delivery time.


SELECT 
    d.rider_id,
	AVG
       (DATEDIFF(MINUTE, CAST(o.order_time AS DATETIME),
    CASE 
        WHEN  CAST(o.order_time AS DATETIME)> CAST( d.delivery_time AS DATETIME) THEN DATEADD(DAY,1, CAST( d.delivery_time AS DATETIME))
        ELSE CAST( d.delivery_time AS DATETIME) 
                  END)
        ) AS avg_delivery_time
FROM orders o
JOIN deliveries AS d
ON o.order_id = d.order_id
WHERE d.delivery_status = 'Delivered'
GROUP BY   d.rider_id
ORDER BY  d.rider_id ASC;




-- Q.11 Monthly Restaurant Growth Ratio: 
-- Calculate each restaurant's growth ratio based on the total number of delivered orders since its joinin
WITH growth_ratio AS (
    SELECT 
        o.restaurant_id,
        YEAR(o.order_date) AS year,
        MONTH(o.order_date) AS month,
        COUNT(o.order_id) AS cr_month_orders,
        LAG(COUNT(o.order_id)) OVER (
            PARTITION BY o.restaurant_id
            ORDER BY YEAR(o.order_date), MONTH(o.order_date)
        ) AS prev_month_orders
    FROM orders o
    JOIN deliveries d
        ON o.order_id = d.order_id
    WHERE d.delivery_status = 'Delivered'
    GROUP BY 
        o.restaurant_id,
        YEAR(o.order_date),
        MONTH(o.order_date)
)

SELECT
    restaurant_id,
    month,
    prev_month_orders,
    cr_month_orders,
    ROUND(
        (CAST(cr_month_orders AS FLOAT) - CAST(prev_month_orders AS FLOAT))
        / CAST(prev_month_orders AS FLOAT) * 100, 2) AS growth_ratio
FROM growth_ratio;


-- Q.12 Customer Segmentation: 
-- Customer Segmentation: Segment customers into 'Gold' or 'Silver' groups based on their total spending 
-- compared to the average order value (AOV). If a customer's total spending exceeds the AOV, 
-- label them as 'Gold'; otherwise, label them as 'Silver'. Write an SQL query to determine each segment's 
-- total number of orders and total revenue

SELECT cx_cateegory,
       SUM(total_orders) as total_orders,
       SUM(total_payment) AS total_amount
    FROM(

SELECT O.customer_id,
       COUNT(O.order_id) as total_orders,
       SUM(O.total_amount) as total_payment,
       CASE
           WHEN SUM(O.total_amount)>(SELECT AVG(total_amount) FROM orders) THEN 'Gold' ELSE 'Silver' END as cx_cateegory
       FROM orders O 
       GROUP BY O.customer_id
       )AS t
       GROUP BY cx_cateegory

-- Q.13 Rider Monthly Earnings: 
-- Calculate each rider's total monthly earnings, assuming they earn 8% of the order amount.

SELECT 
	d.rider_id,
	FORMAT(o.order_date, 'mm-yy') as month,
	SUM(total_amount) as revenue,
	SUM(total_amount)* 0.08 as riders_earning
FROM orders as o
JOIN deliveries as d
ON o.order_id = d.order_id
GROUP BY d.rider_id,FORMAT(o.order_date, 'mm-yy')
ORDER BY SUM(total_amount) ,SUM(total_amount)* 0.08 DESC





-- Q.14 Rider Ratings Analysis: 
-- Find the number of 5-star, 4-star, and 3-star ratings each rider has.
-- riders receive this rating based on delivery time.
-- If orders are delivered less than 15 minutes of order received time the rider get 5 star rating,
-- if they deliver 15 and 20 minute they get 4 star rating 
-- if they deliver after 20 minute they get 3 star rating.


SELECT 
	rider_id,
	stars,
	COUNT(*) as total_stars
FROM
(
	SELECT
		D.rider_id,
		CASE 
			WHEN DATEDIFF(MINUTE,O.order_time,D.delivery_time) < 15 THEN '5 star'
			WHEN DATEDIFF(MINUTE,O.order_time,D.delivery_time) BETWEEN 15 AND 20 THEN '4 star'
			ELSE '3 star'
		END as stars  
FROM orders as O
JOIN deliveries as D
ON o.order_id = d.order_id
WHERE delivery_status = 'Delivered'
	) as t1
GROUP BY rider_id,stars
ORDER BY rider_id,COUNT(*) DESC


-- Q.15 Order Frequency by Day: 
-- Analyze order frequency per day of the week and identify the peak day for each restaurant.

SELECT * FROM
(   SELECT 
		r.restaurant_name,
		DATEPART(DAY,o.order_date) as day,
		COUNT(o.order_id) as total_orders,
		DENSE_RANK() OVER(PARTITION BY r.restaurant_name ORDER BY COUNT(o.order_id) DESC) as rank
	FROM orders as o
	JOIN
	restaurants as r
	ON o.restaurant_id = r.restaurant_id
	GROUP BY r.restaurant_name, DATEPART(DAY,o.order_date)
	) as t1
WHERE rank = 1

-- Q.16 Customer Lifetime Value (CLV): 
-- Calculate the total revenue generated by each customer over all their orders.

SELECT 
	o.customer_id,
	c.customer_name,
	SUM(o.total_amount) as CLV
FROM orders as o
JOIN customers as c
ON o.customer_id = c.customer_id
GROUP BY o.customer_id,c.customer_name
ORDER BY o.customer_id ASC


-- Q.17 Monthly Sales Trends: 
-- Identify sales trends by comparing each month's total sales to the previous month.

SELECT 
	DATEPART(YEAR , order_date) as year,
	DATEPART(MONTH , order_date) as month,
	SUM(total_amount) as total_sale,
	LAG(SUM(total_amount), 1) OVER(ORDER BY DATEPART(YEAR , order_date), DATEPART(MONTH , order_date)) as prev_month_sale
FROM orders
GROUP BY DATEPART(YEAR , order_date),DATEPART(MONTH , order_date)

-- Q.18 Rider Efficiency: 
-- Evaluate rider efficiency by determining average delivery times and identifying those with the lowest and highest averages

WITH new_table AS (
    SELECT 
        d.rider_id AS riders_id,
        DATEDIFF(
            MINUTE,
            CAST(o.order_time AS DATETIME),
            CASE
                WHEN CAST(o.order_time AS DATETIME) > CAST(d.delivery_time AS DATETIME)
                THEN DATEADD(DAY, 1, CAST(d.delivery_time AS DATETIME))
                ELSE CAST(d.delivery_time AS DATETIME)
            END
        ) AS time_diff
    FROM orders o
    JOIN deliveries d
        ON o.order_id = d.order_id
    WHERE d.delivery_status = 'Delivered'
),
riders_time AS (
    SELECT 
        riders_id,
        AVG(time_diff) AS avg_time
    FROM new_table
    GROUP BY riders_id
)
SELECT 
    MIN(avg_time) AS lowest_avg_time,
    MAX(avg_time) AS highest_avg_time
FROM riders_time;




-- Q.19 Order Item Popularity: 
-- Track the popularity of specific order items over time and identify seasonal demand spikes.

SELECT order_item,Season,COUNT(order_id) as total_orders
FROM(
SELECT *,
         DATEPART(MONTH,order_date) as month,
         CASE
             WHEN DATEPART(MONTH,order_date) BETWEEN 4 AND 6 THEN 'Summer'
             WHEN DATEPART(MONTH,order_date) BETWEEN 6 AND 9 THEN 'Spring'
             ELSE 'Winter'
             END AS Season
FROM orders
)T
GROUP BY order_item,Season
ORDER BY order_item, COUNT(order_id) DESC




-- Q.20 Rank each city based on the total revenue for last year 2023 

SELECT 
	r.city,
	SUM(total_amount) as total_revenue,
	RANK() OVER(ORDER BY SUM(total_amount) DESC) as city_rank
    FROM orders as o
    JOIN
    restaurants as r
    ON o.restaurant_id = r.restaurant_id
    WHERE DATEPART(YEAR,order_date)=2023
   GROUP BY r.city











