/*This is to ensure data is reliable before analysis.*/

-- 1. Row Count Validation

SELECT 
    (SELECT COUNT(*) FROM orders) AS orders_count,
    (SELECT COUNT(*) FROM pizza_types) AS pizza_types_count,
    (SELECT COUNT(*) FROM order_details) AS order_details_count,
    (SELECT COUNT(*) FROM pizzas) AS pizzas_count;

-- 2. Null and Invalid value checks

-- missing dates or times in orders table
SELECT * 
FROM orders
WHERE order_date IS NULL OR order_time IS NULL;

--missing quantity or invalid quantity in order_details table
SELECT *
FROM order_details
WHERE quantity IS NULL OR quantity <= 0;

-- missing prices or invalid prices in pizzas table
SELECT * 
FROM pizzas
WHERE price IS NULL OR price < 0;

-- 3. Referential Integrity Checks
-- order_details with non-existent orders
SELECT *
FROM order_details od   
LEFT JOIN orders o ON od.order_id = o.order_id
WHERE o.order_id IS NULL;

-- order_details with non-existent pizzas

SELECT *
FROM order_details
    LEFT JOIN pizzas ON order_details.pizza_id = pizzas.pizza_id
WHERE pizzas.pizza_id IS NULL;

-- 4. Duplicate Records Check

-- duplicate orders
SELECT 
    order_id,
    COUNT(order_id) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(order_id) > 1;

-- duplicate order_details
SELECT 
    order_details_id,
    COUNT(order_details_id) AS duplicate_count
FROM order_details
GROUP BY order_details_id
HAVING COUNT(order_details_id) > 1;

-- duplicate pizzas
SELECT 
    pizza_id,
    COUNT(pizza_id) AS duplicate_count
FROM pizzas
GROUP BY pizza_id
HAVING COUNT(pizza_id) > 1;

-- duplicate pizza_types
SELECT 
    pizza_type_id,
    COUNT(pizza_type_id) AS duplicate_count
FROM pizza_types
GROUP BY pizza_type_id
HAVING COUNT(pizza_type_id) > 1;

