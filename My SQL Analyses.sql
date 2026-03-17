/* =====================================================
   1️⃣ CREATE DATABASE
===================================================== */

CREATE DATABASE ecommerce_analysis;
USE ecommerce_analysis;


/* =====================================================
   2️⃣ CREATE TABLES
===================================================== */

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    segment VARCHAR(50),
    city VARCHAR(50),
    join_date DATE
);

-- Orders Table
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

-- Returns Table
CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    order_id INT,
    return_date DATE,
    reason VARCHAR(100)
);


/* =====================================================
   3️⃣ CORE BUSINESS KPIs
===================================================== */

-- Total Revenue
SELECT ROUND(SUM(sales),2) AS total_revenue
FROM orders;

-- Total Profit
SELECT ROUND(SUM(profit),2) AS total_profit
FROM orders;

-- Profit Margin %
SELECT ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin_percent
FROM orders;

-- Total Orders
SELECT COUNT(order_id) AS total_orders
FROM orders;

-- Unique Customers
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM orders;


/* =====================================================
   4️⃣ SALES ANALYSIS
===================================================== */

-- Monthly Sales Trend
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
       ROUND(SUM(sales),2) AS monthly_sales
FROM orders
GROUP BY month
ORDER BY month;

-- Region-wise Performance
SELECT region,
       ROUND(SUM(sales),2) AS revenue,
       ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY region
ORDER BY revenue DESC;

-- Category-wise Performance
SELECT category,
       ROUND(SUM(sales),2) AS revenue,
       ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY category
ORDER BY revenue DESC;


/* =====================================================
   5️⃣ CUSTOMER ANALYSIS
===================================================== */

-- Top 10 Customers by Revenue
SELECT c.customer_name,
       ROUND(SUM(o.sales),2) AS total_spent
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- Repeat Customers
SELECT customer_id,
       COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING total_orders > 1
ORDER BY total_orders DESC;

-- Segment Performance
SELECT c.segment,
       ROUND(SUM(o.sales),2) AS revenue,
       ROUND(SUM(o.profit),2) AS profit
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.segment;


/* =====================================================
   6️⃣ RETURN ANALYSIS
===================================================== */

-- Return Rate %
SELECT ROUND((COUNT(r.order_id)/COUNT(o.order_id))*100,2) 
       AS return_rate_percent
FROM orders o
LEFT JOIN returns r
ON o.order_id = r.order_id;

-- Return Reason Analysis
SELECT reason,
       COUNT(*) AS total_returns
FROM returns
GROUP BY reason
ORDER BY total_returns DESC;


/* =====================================================
   7️⃣ ADVANCED ANALYSIS
===================================================== */

-- Customer Lifetime Value (CLV)
SELECT customer_id,
       ROUND(SUM(sales),2) AS lifetime_value
FROM orders
GROUP BY customer_id
ORDER BY lifetime_value DESC;

-- Discount Impact on Profit
SELECT discount,
       ROUND(AVG(profit),2) AS avg_profit
FROM orders
GROUP BY discount
ORDER BY discount DESC;