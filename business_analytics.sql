SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM products;
SELECT * FROM customers;

--Find total revenue excluding cancelled--
WITH noncancelled_orders AS
(
SELECT o.order_id,o.order_status, oi.quantity ,oi.product_id
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id
WHERE order_status != 'Cancelled'
),
product_price_quantity AS
(
SELECT n.product_id, n.quantity,p.price
FROM noncancelled_orders n
INNER JOIN products p
ON n.product_id = p.product_id
)
SELECT SUM(quantity * price) 
FROM product_price_quantity;

--Top selling products using CTE--

WITH noncancelled_orders AS
(
SELECT o.order_id,o.order_status, oi.quantity ,oi.product_id
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id
WHERE order_status != 'Cancelled'
),
selling_products AS
(
SELECT n.order_id,p.product_id,p.product_name,p.price,n.quantity
FROM noncancelled_orders n
INNER JOIN products p
ON n.product_id = p.product_id
)
SELECT product_id, product_name,
SUM(quantity) AS total_quantity_sold,
SUM(quantity * price) AS total_revenue
FROM selling_products
GROUP BY product_id,product_name
ORDER BY SUM(quantity * price) DESC
LIMIT 5;

--Top selling products without using CTE--

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * p.price) AS total_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

--customer spending analysis--
SELECT c.customer_id, c.customer_name,c.city,
COUNT(DISTINCT o.order_id) AS total_orders,
SUM(oi.quantity) AS total_items_purchased,
SUM(oi.quantity* p.price) AS total_spending
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id
INNER JOIN products p
ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_id,c.customer_name,c.city
ORDER BY total_spending DESC
LIMIT 5;

--Which customers have placed more than one non-cancelled order?--

SELECT c.customer_id,c.customer_name,
COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;

--Which city generates the highest revenue for TechMart?--
SELECT c.city , COUNT(DISTINCT o.order_id) AS total_orders,
SUM(oi.quantity * p.price) AS total_revenue
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id
INNER JOIN products p
ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.city
ORDER BY total_revenue DESC
LIMIT 1;

--For each product category, find the highest-revenue product.--
WITH product_sales AS
(
SELECT
    p.category,
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * p.price) AS total_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY
    p.category,
    p.product_id,
    p.product_name

),
ranked_products AS (
SELECT *,
RANK()OVER(
PARTITION BY category ORDER BY total_revenue DESC) AS revenue_rank
FROM product_sales
)
SELECT category, product_name,total_quantity_sold,total_revenue
FROM ranked_products
WHERE revenue_rank = 1
ORDER BY total_revenue DESC;

--Identify customers whose total spending is above the average customer spending.--

WITH customer_total_spending AS
(
SELECT c.customer_id, c.customer_name,c.city,
SUM(oi.quantity* p.price) AS total_spending
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id
INNER JOIN products p
ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_id,c.customer_name,c.city
)
,avg_customer_spending AS
(
SELECT *, 
AVG(total_spending)OVER() AS avg_spending 
FROM customer_total_spending
)
SELECT customer_id, customer_name, city,total_spending FROM 
avg_customer_spending
WHERE total_spending > avg_spending;

--Show the monthly revenue and number of orders for each month, excluding cancelled orders.--

SELECT DATE_TRUNC('month' ,o.order_date) AS sales_month,
COUNT(DISTINCT o.order_id) AS total_orders,
SUM(oi.quantity * p.price) AS total_revenue,
ROUND(
           SUM(oi.quantity * p.price)
           / COUNT(DISTINCT o.order_id),
           2
       ) AS average_order_value
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id
INNER JOIN products p
ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY DATE_TRUNC('month' ,o.order_date);

--For every customer, show their total spending, their rank among all customers by spending, and how much their spending differs from the overall average customer spending.--
WITH customer_total_revenue AS
(
SELECT c.customer_id, c.customer_name,c.city,
SUM(oi.quantity* p.price) AS total_revenue
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id
INNER JOIN products p
ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_id,c.customer_name,c.city
)
,avg_customer_spending AS
(
SELECT *, 
AVG(total_revenue)OVER() AS avg_spending 
FROM customer_total_revenue
)

SELECT customer_id,customer_name,city,total_revenue,
RANK()OVER(ORDER BY total_revenue DESC) AS spending_rank,
total_revenue - avg_spending AS difference_from_average
FROM avg_customer_spending;