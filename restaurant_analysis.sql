USE restaurant_db;
-- Orders with more than 12 items
SELECT order_id,
COUNT(item_id) AS total_items
FROM order_details
GROUP BY order_id
HAVING COUNT(item_id) >12; 

 SELECT menu_item_id, item_name, category, price,
order_details_id, order_id, order_date, order_time, item_id
FROM menu_items
JOIN order_details
ON menu_item_id = order_details_id;

SELECT * FROM menu_items mi
JOIN order_details od
ON menu_item_id = order_details;

--  The least and most order items & their category
SELECT category,
 item_name, 
COUNT(item_id) AS total_ordered
FROM order_details 
JOIN menu_items
ON menu_item_id = order_details_id
GROUP BY category, item_name
ORDER BY total_ordered;

-- Top 5 orders
SELECT category,
 item_name, 
COUNT(item_id) AS total_ordered
FROM order_details 
JOIN menu_items
ON menu_item_id = order_details_id
GROUP BY category, item_name
ORDER BY total_ordered DESC LIMIT 5;

-- The order with highest spending
SELECT*
FROM order_details 
JOIN menu_items
ON menu_item_id = order_details_id
ORDER BY price DESC LIMIT 1;

-- Top 5 orders with highest spending
SELECT*
FROM order_details 
JOIN menu_items
ON menu_item_id = order_details_id
ORDER BY price DESC LIMIT 5;







