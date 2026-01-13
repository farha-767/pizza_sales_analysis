-- Time based Trends

-- Monthly revenue trend
SELECT 
    EXTRACT(MONTH FROM o.order_date) AS month,
    ROUND(SUM(od.quantity * p.price),1) AS total_revenue
FROM 
    orders o 
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY month
ORDER BY month;


-- Peak order hours

SELECT 
    EXTRACT(HOUR FROM order_time) AS hour,
    COUNT(order_id) AS orders,
    RANK () OVER(ORDER BY COUNT(order_id) DESC) AS demand_rank
FROM orders 
GROUP BY hour;


--  Monthly orders Trend.

SELECT 
    EXTRACT(MONTH FROM o.order_date) AS month,
    COUNT(order_id) AS orders
FROM orders o
GROUP BY month
ORDER BY month;

--  Top 3 months which drove most revenue

SELECT 
    EXTRACT(MONTH FROM o.order_date) AS month,
    SUM(od.quantity * p.price) AS total_revenue
FROM 
    orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY month
ORDER BY total_revenue DESC
LIMIT 3;