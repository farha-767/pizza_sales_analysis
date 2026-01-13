-- run these in the terminal

-- Import Orders data
\copy orders(order_id, order_date, order_time) FROM 'csv_files/orders.csv' DELIMITER ',' CSV HEADER;

-- Import Pizza Types data
\copy pizza_types FROM 'csv_files/pizza_types.csv' WITH (FORMAT csv, HEADER true, ENCODING 'WIN1252');

-- Import Order Details data
\copy order_details FROM 'csv_files/order_details.csv' WITH (FORMAT csv, HEADER true, ENCODING 'WIN1252');


-- Import Pizzas data
\copy pizzas FROM 'csv_files/pizzas.csv' WITH (FORMAT csv, HEADER true, ENCODING 'WIN1252');




SELECT * FROM order_details LIMIT 10;
