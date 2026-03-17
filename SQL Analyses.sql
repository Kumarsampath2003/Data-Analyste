CREATE DATABASE ecommerce_analysis;
USE ecommerce_analysis;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    segment VARCHAR(50),
    city VARCHAR(50),
    join_date DATE
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    region VARCHAR(50),
    category VARCHAR(50),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(4,2),
    profit DECIMAL(10,2)
);
CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    order_id INT,
    return_date DATE,
    reason VARCHAR(100)
);
SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
 #Data validation
 
 SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_returns FROM returns;

SELECT *
FROM orders
WHERE sales IS NULL 
   OR profit IS NULL 
   OR order_date IS NULL;
   
   SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

#CORE BUSINESS KPIs
#Total Revanue
SELECT ROUND(SUM(sales),2) AS total_revenue
FROM orders;

#Total Profit
SELECT ROUND(SUM(profit),2) AS total_profit
FROM orders;

#Profit Margin %
SELECT 
ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin_percent
FROM orders;

#SALES ANALYSIS

# 1 Monthly Sales Trend
SELECT 
DATE_FORMAT(order_date,'%Y-%m') AS month,
ROUND(SUM(sales),2) AS monthly_sales
FROM orders
GROUP BY month
ORDER BY month;

# 2 Region-wise Performance
SELECT 
region,
ROUND(SUM(sales),2) AS revenue,
ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY region
ORDER BY revenue DESC;

# 3 Category-wise Sales

SELECT 
category,
ROUND(SUM(sales),2) AS revenue,
ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY category
ORDER BY revenue DESC;

#PHASE 4: CUSTOMER ANALYSIS

#Top 10 Customers by Revenue

SELECT 
c.customer_name,
ROUND(SUM(o.sales),2) AS total_spent
FROM orders o
JOIN customers c 
ON o.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 10;

# 2 Repeat Customers
SELECT 
customer_id,
COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING total_orders > 1
ORDER BY total_orders DESC;

# 3 Segment Performance
SELECT 
c.segment,
ROUND(SUM(o.sales),2) AS revenue,
ROUND(SUM(o.profit),2) AS profit
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.segment;

#PHASE 5: RETURN ANALYSIS

# 1 Return Rate %
SELECT 
ROUND((COUNT(r.order_id)/COUNT(o.order_id))*100,2) AS return_rate_percent
FROM orders o
LEFT JOIN returns r
ON o.order_id = r.order_id;

# Return Reason Analysis
SELECT 
reason,
COUNT(*) AS total_returns
FROM returns
GROUP BY reason
ORDER BY total_returns DESC;

#PHASE 6: ADVANCED ANALYSIS (INTERVIEW LEVEL)

# 1 High Discount Impact on Profit
SELECT 
discount,
ROUND(AVG(profit),2) AS avg_profit
FROM orders
GROUP BY discount
ORDER BY discount DESC;

# 2 Customer Lifetime Value (CLV)
SELECT 
customer_id,
ROUND(SUM(sales),2) AS lifetime_value
FROM orders
GROUP BY customer_id
ORDER BY lifetime_value DESC;

