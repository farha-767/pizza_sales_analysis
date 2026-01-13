/* Menu Performance Analysis */

-- Top-selling pizzas

SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_sold
FROM order_details od 
    JOIN pizzas p ON od.pizza_id = p.pizza_id 
    JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY
    pizza_name
ORDER BY total_sold DESC
LIMIT 10;

-- Revenue by Pizza category

SELECT 
  pt.category,
  SUM(od.quantity * p.price) AS category_revenue
FROM order_details od 
JOIN pizzas p ON od.pizza_id = p.pizza_id
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY category_revenue DESC;

-- total orders by Pizza category

SELECT 
    pt.category,
    COUNT(o.order_id) AS total_orders
FROM orders o 
    LEFT JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas p ON od.pizza_id = p.pizza_id
    JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_orders DESC;

-- Revenue by pizza with Rank(window function)
SELECT
    pt.name AS pizza_name,
    SUM(od.quantity * p.price) AS total_revenue,
    RANK() OVER(ORDER BY SUM(od.quantity * p.price) DESC) AS revenue_rank
FROM 
    order_details od 
    JOIN pizzas p ON od.pizza_id = p.pizza_id
    JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pizza_name;

-- Percentage Contribution by Category

WITH category_revenue AS (
    SELECT 
        pt.category,
        SUM(od.quantity * p.price) AS revenue
    FROM order_details od
        JOIN pizzas p ON od.pizza_id = p.pizza_id
        JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category
    )


SELECT 
    *,
    ROUND(revenue*100 / SUM(revenue) OVER(), 2) AS revenue_percentage
FROM 
    category_revenue;

-- Revenue by pizza sizes

SELECT 
    p.size AS pizza_size,
    SUM(od.quantity * p.price) AS revenue,
    RANK () OVER(ORDER BY SUM(od.quantity * p.price) DESC) AS size_rank
FROM order_details od
    JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY pizza_size;

