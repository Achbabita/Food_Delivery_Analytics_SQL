
select * from orders;

-- 1. Find top 1 outlets by cusine type without using limit and top function

-- 1st answer

select Cuisine, Restaurant_id, total_orders
from (
 select Cuisine, Restaurant_id, count(*) as total_orders,
  Rank() over( 
  Partition by Cuisine
  Order by count(*) DESC
  ) as rnk
 
 from orders
  group by Cuisine, Restaurant_id
) t
where rnk=1

    -- 2nd answer

With ranked_orders as (
 Select Cuisine, Restaurant_id, count(*) as total_orders,
 Rank() over(
 Partition by Cuisine
 ORDER by count(*) DESC
 ) As rnk
 from orders 
 group by Cuisine, Restaurant_id
 )

 Select * 
 from ranked_orders 
 where rnk=1;

 -- 2 Find the daily new customer count from the launch date (everyday how many new customers are we acquiring)

 WITH first_orders AS (
 Select Customer_code, MIN(CAST(Placed_at AS DATE)) as first_order_date
 from orders
 GROUP BY Customer_code
)
Select first_order_date, count(*) AS no_of_new_customers
from first_orders
Group By first_order_date
Order By first_order_date
;


-- 3. Count of all the users who were acquired in Jan 2025 and placed only one order in Jan
--   and did not place any other order.
select count (*) As customer_count
From (
	select Customer_code,
		Min(CAST(Placed_at AS DATE)) as first_order_date,
		Count(*) As total_orders
	From orders
	Group By Customer_code

)t

Where first_order_date >= '2025-01-01'
	And first_order_date< '2025-02-01'
	And total_orders = 1;
 
   
-- 4. List all the customers with no order in last 7 days but were acquired one month ago with their first order on promo

WITH customer_orders AS (
    SELECT Customer_code,
           MIN(Placed_at) AS first_order_date,
           MAX(Placed_at) AS latest_order_date
    FROM orders
    GROUP BY Customer_code
)

SELECT customer_orders.*,  
       orders.Promo_code_Name AS first_order_promo
FROM customer_orders
INNER JOIN orders
    ON customer_orders.Customer_code = orders.Customer_code
   AND customer_orders.first_order_date = orders.Placed_at
WHERE latest_order_date < DATEADD(DAY, -7, GETDATE())
  AND first_order_date < DATEADD(MONTH, -1, GETDATE())
  AND orders.Promo_code_Name IS NOT NULL;


 -- 5. Growth team is planning to create a trigger that will target customers after their every third
 -- order with a personalized communication and they have asked you to create a query for this

 With customer_order_sequence as (
 select   Customer_code,
        Order_id,
        Placed_at,
 row_number() over( 
 partition by Customer_code order by Placed_at) as order_number
 from orders
 )
 select   Customer_code,
        Order_id,
        Placed_at,
		order_number
 from customer_order_sequence 
 where order_number %3 =0 
 -- (for today only) AND CAST(Placed_at AS DATE) = CAST(GETDATE() AS DATE);


--  6. least customers who placed more than one order and all their orders on promo code only

select Customer_code, COUNT(*) as no_of_orders, count(Promo_code_Name) as promo_orders
from orders
group by Customer_code
Having count(*) >= 2
AND count(*) = Count(Promo_code_Name)
;



 -- 7. what percent of customers were originally acquired in Jan 2025. (place their order first without promo code

 -- 1st way :

 WITH cte AS (
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY Customer_code 
               ORDER BY Placed_at
           ) AS rn
    FROM orders
)
SELECT 
    COUNT(CASE 
              WHEN rn = 1 
              AND Promo_code_Name IS NULL
              AND Placed_at >= '2025-01-01'
              AND Placed_at < '2025-02-01'
              THEN Customer_code 
         END) 
    * 100.0 / COUNT(DISTINCT Customer_code) AS percentage
FROM cte;


	-- 2nd way: 

	SELECT 
    COUNT(*) * 100.0 / (SELECT COUNT(DISTINCT Customer_code) FROM orders) AS percentage
FROM (
    SELECT 
        Customer_code,
        MIN(Placed_at) AS first_order_date
    FROM orders
    GROUP BY Customer_code
) c
INNER JOIN orders o
    ON c.Customer_code = o.Customer_code
    AND c.first_order_date = o.Placed_at
WHERE c.first_order_date >= '2025-01-01'
  AND c.first_order_date < '2025-02-01'
  AND o.Promo_code_Name IS NULL;
