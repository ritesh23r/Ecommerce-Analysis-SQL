-- CHECK IF THERE IS ANY ORDER.CUSTOMER_ID WHICH IS NOT IN CUSTOMERS.CUSTOMER_ID 

SELECT o.customer_id FROM orders o 
LEFT JOIN customers c 
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- CHECK IF THERE IS ANY ORDER_PAYMENTS.ORDER_ID WHICH IS NOT IN ORDERS.ORDER_ID 

SELECT op.order_id FROM order_payments op 
LEFT JOIN orders o 
ON op.order_id = o.order_id
WHERE o.order_id IS NULL;

--REVENUE FORM ITEMS

SELECT
	ROUND(SUM(price + freight_value),2) AS total_revenue
FROM order_items;

--TOP SELLING PRODUCT

SELECT
	product_id , count(*) AS total_orders
FROM order_items
GROUP BY product_id
ORDER BY total_orders DESC
LIMIT 10;

--Most Expensive Product

SELECT
	product_id , ROUND(AVG(price)) AS avg_price
FROM order_items
GROUP BY product_id
ORDER BY avg_price DESC
LIMIT 10;

--Revenue Per Customer

SELECT
	o.customer_id, ROUND(SUM(oi.price + oi.freight_value),2) AS total_spent
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY o.customer_id
ORDER BY total_spent DESC
LIMIT 10;

--TOP PRODUCT CATEGORIES BY ORDERS

SELECT 
	p.product_category_name , COUNT(*) AS total_orders
FROM order_items oi 
JOIN products p
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY total_orders DESC;

--REVENUE BY CATEGORY

SELECT 
	p.product_category_name, ROUND(SUM(oi.price + oi.freight_value),2) AS revenue
FROM order_items oi
JOIN products p
ON p.product_id = oi.product_id 
GROUP BY p.product_category_name 
ORDER BY revenue DESC;

--AVERAGE PRICE PER CATEGORY

SELECT 
	p.product_category_name, ROUND(AVG(oi.price), 1) AS avg_price
FROM order_items oi
JOIN products p
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY avg_price DESC;
