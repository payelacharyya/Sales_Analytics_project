--CREATING TABLES--
CREATE TABLE customers 
(
customer_id INT PRIMARY KEY,
customer_name VARCHAR(100) NOT NULL,
city VARCHAR(50) NOT NULL,
gender VARCHAR(10) CHECK(gender IN ('Male','Female')),
signup_date DATE NOT NULL
);
SELECT * FROM customers;

CREATE TABLE products
(
product_id INT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
category VARCHAR(50) NOT NULL,
price NUMERIC(10,2) CHECK(price >0)
);

CREATE TABLE orders
(
order_id INT PRIMARY KEY,
customer_id INT, 
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id),
order_date DATE NOT NULL,
payment_method VARCHAR(30) CHECK(payment_method IN('Credit Card','Debit Card','UPI','Cash')) 
);

CREATE TABLE order_items
(
order_item_id INT PRIMARY KEY,
order_id INT,
FOREIGN KEY(order_id)
REFERENCES orders(order_id),
product_id INT,
FOREIGN KEY(product_id)
REFERENCES products(product_id),
quantity INT CHECK(quantity > 0)
);

ALTER TABLE orders
ADD COLUMN order_status VARCHAR(20)
CHECK(order_status IN('Processing','Shipped','Delivered','Cancelled','Placed'));

ALTER TABLE products
ADD COLUMN stock_quantity INT CHECK (stock_quantity >= 0);

alter table customers
add column customer_email VARCHAR(100) UNIQUE,
add column customer_phone_number VARCHAR(20) UNIQUE;

SELECT * FROM order_items;