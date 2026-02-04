-- Create a dedicated database for e-commerce analytics project
CREATE DATABASE ecommerce;

-- Switch to the ecommerce database
USE ecommerce;

-- State level sales and profit performance
CREATE VIEW vw_sales_profit_state AS
SELECT 
    c.state,
    SUM(oi.total_price) AS total_sales,
    SUM((oi.unit_price - p.cost_price) * oi.quantity) AS total_profit
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.state;


-- Monthly sales trend for time-based analysis
CREATE VIEW vw_monthly_sales AS
SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(oi.total_price) AS monthly_sales
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
GROUP BY month;


-- Identify best selling products
CREATE VIEW vw_top_products AS
SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.total_price) AS total_sales
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 10;

-- Products generating sales but low profit
CREATE VIEW vw_low_profit_products AS
SELECT 
    p.product_name,
    SUM((oi.unit_price - p.cost_price) * oi.quantity) AS total_profit
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
HAVING total_profit < 5000;


-- Customers contributing highest revenue
CREATE VIEW vw_top_customers AS
SELECT 
    c.customer_name,
    SUM(oi.total_price) AS total_spent
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 10;


SELECT * FROM vw_sales_profit_state;
SELECT * FROM vw_monthly_sales;
SELECT * FROM vw_top_products;
SELECT * FROM vw_low_profit_products;
SELECT * FROM vw_top_customers;



