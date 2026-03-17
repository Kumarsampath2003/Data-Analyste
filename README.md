🛒 E-Commerce Sales Data Analysis Project
📌 Project Overview

This project analyzes an E-Commerce sales dataset to identify business insights, customer behavior patterns, product performance, and revenue trends.

The goal is to help businesses improve sales strategy, optimize inventory, and increase profitability using SQL, Excel, Python, and Power BI.

🎯 Business Objectives

Analyze monthly and yearly sales performance

Identify top-selling products and categories

Analyze customer purchasing behavior

Measure revenue, profit, and discount impact

Identify high-value customers

Create interactive dashboards for decision-making

🛠️ Tools & Technologies Used

SQL – Data extraction & querying

Excel – Data cleaning & pivot analysis

Python (Pandas, Matplotlib) – Data processing & visualization

Power BI – Interactive dashboard creation

📂 Dataset Information

The dataset contains:

Order ID

Order Date

Customer ID

Product Name

Category

Quantity

Price

Discount

Profit

Region

Payment Mode

🔍 Project Workflow
1️⃣ Data Cleaning

Removed null values

Handled duplicate records

Standardized date formats

Created calculated columns (Revenue, Profit Margin)

2️⃣ SQL Analysis

Total Revenue & Profit calculation

Top 10 selling products

Region-wise sales performance

Monthly revenue trend

Customer segmentation

Example SQL Query:

SELECT Category, SUM(Revenue) AS Total_Revenue
FROM ecommerce_data
GROUP BY Category
ORDER BY Total_Revenue DESC;
3️⃣ Excel Analysis

Pivot Tables for sales summary

KPI calculations

Monthly sales trend charts

Customer contribution analysis

4️⃣ Python Analysis

Data preprocessing using Pandas

Exploratory Data Analysis (EDA)

Visualization using Matplotlib

Correlation analysis

Example:

df.groupby("Category")["Revenue"].sum().plot(kind="bar")
5️⃣ Power BI Dashboard

Dashboard includes:

Revenue KPI Cards

Monthly Sales Trend

Top Products

Region-wise Sales Map

Profit Analysis

Customer Segmentation

📊 Key Insights

Electronics category generated highest revenue

20% of customers contributed 65% of total sales

Discounts above 25% reduced overall profit margin

South region showed highest repeat purchase rate

🚀 Business Impact

Improved inventory planning

Optimized discount strategy

Identified high-value customers

Increased profit margin through data-driven insights

📁 Project Structure
Ecommerce-Data-Analysis/
│
├── Dataset/
├── SQL Queries/
├── Python Notebook/
├── PowerBI Dashboard/
├── Excel Analysis/
└── README.md
📌 Future Improvements

Add predictive sales forecasting

Implement customer churn prediction

Deploy dashboard online

👨‍💻 Author

Kumar
Data Analyst | SQL | Python | Power BI | Excel
