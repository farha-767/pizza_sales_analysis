-- Performing sales analysis   

-- Total Revenue

SELECT * FROM order_details LIMIT 5;
SELECT * FROM pizza_types LIMIT 5;

SELECT 
    SUM(od.quantity * p.price) AS total_revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id;

-- Orders per Day

SELECT  
    COUNT(order_id) AS orders,
    order_date
FROM orders
GROUP BY order_date
ORDER BY order_date;

-- Peak Order Hours

SELECT 
    EXTRACT(HOUR FROM order_time) AS order_hour,
    COUNT(order_id) AS orders_count
FROM orders
GROUP BY order_hour
ORDER BY orders_count DESC
LIMIT 5;


-- Top selling pizzas

SELECT 
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_sold
FROM order_details od
JOIN Pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_sold DESC
LIMIT 5;


-- Average Order Value
SELECT 
    AVG(order_total) AS average_order_value
FROM (
    SELECT 
        o.order_id,
        SUM(od.quantity * p.price) AS order_total
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas p ON od.pizza_id = p.pizza_id
    GROUP BY o.order_id
) AS order_totals;


-- Revenue Outliers

SELECT
    o.order_id,
    SUM(od.quantity * p.price) AS order_value
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY o.order_id
HAVING SUM(od.quantity * p.price) > 100;

-- Daily Revenue with Running Total

WITH daily_revenue AS(
    SELECT 
        o.order_date,
        SUM(od.quantity * p.price) AS revenue
    FROM 
        orders o 
        JOIN order_details od ON o.order_id = od.order_id
        JOIN pizzas p ON od.pizza_id = p.pizza_id
    GROUP BY o.order_date
)

SELECT 
    order_date,
    revenue,
    SUM(revenue) OVER (ORDER BY order_date) AS running_total
FROM 
    daily_revenue;




