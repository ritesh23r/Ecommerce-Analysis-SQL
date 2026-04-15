

--CREATE TABLE-------



-- CREATE TABLE CUSTOMERS 

CREATE TABLE customers (
	customer_id TEXT PRIMARY KEY,
	customer_unique_id TEXT,
	customer_zip_code_prefix INT,
	customer_city TEXT,
	customer_state TEXT
);

-- CREATE TABLE ORDERS 

CREATE TABLE orders (
	order_id TEXT PRIMARY KEY ,
	customer_id TEXT,
	order_status TEXT,
	order_purchase_timestamp TIMESTAMP,
	order_approved_at TIMESTAMP,
	order_delivered_carrier_data TIMESTAMP,
	order_delivered_customer_data TIMESTAMP,
	order_estimated_delivery_data TIMESTAMP
);

-- CREATE TABLE ORDER_PAYMENTS 

CREATE TABLE order_payments (
	order_id TEXT,
	payment_sequential INT,
	payment_type TEXT,
	payment_installments INT,
	payment_value NUMERIC
);

-- CREATE TABLE ORDER_ITEMS 

CREATE TABLE order_items (
	order_id TEXT ,
	order_item_id INT,
	product_id TEXT,
	seller_id TEXT,
	shipping_limit_data TIMESTAMP,
	price NUMERIC,
	freight_value NUMERIC
);

-- CREATE TABLE PRODUCTS

CREATE TABLE products (
	product_id TEXT PRIMARY KEY,
	product_category_name TEXT,
	product_name_length INT ,
	product_description_length INT,
	product_photos_qty INT,
	product_weight_q INT ,
	product_lenght_cm INT ,
	product_height_cm INT,
	product_width_cm INT
);



-- FOREIGN KEY --------



--MAKING RELATION BETWEEN CUSTOMERS AND ORDERS

ALTER TABLE orders 
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);

--MAKING RELATION BETWEEN ORDERS AND ORDER_PAYMENTS

ALTER TABLE order_payments
ADD CONSTRAINT fk_payments_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);

--MAKING RELATION BETWEEN ORDERS AND ORDER_ITEMS

ALTER TABLE order_items 
ADD CONSTRAINT fk_items_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);

--MAKING RELATION BETWEEN ORDER_ITEMS AND PRODUCTS

ALTER TABLE order_items
ADD CONSTRAINT fk_items_product
FOREIGN KEY (product_id)
REFERENCES products(product_id);