E-Commerce Sales & Profitability Analysis Dashboard

Purpose:
This project leverages data-driven insights to analyze e-commerce sales performance, product profitability, and customer revenue contribution using a complete analytics pipeline from Excel → MySQL → Power BI.
The dashboard is designed for business analysts and management teams to track KPIs, identify low-margin products, understand regional performance, and recognize high-value customers for strategic decision-making.

Project Scope

Data Preparation & Cleaning
Performed data cleaning and standardization on raw transactional CSV files using Excel. Ensured consistency in column formats, removed duplicates and null values, and corrected date and numeric data types before database storage.

Database Design & SQL Analysis

Designed a relational database in MySQL with proper Primary Keys, Foreign Keys, and Indexes to simulate real production databases.
Created business-focused SQL Views to analyze:
State-wise sales and profit performance
Top revenue-generating products
Identification of low-profit products
Customer revenue contribution analysis

Dashboard Development

Built an interactive 3-page Power BI dashboard connected live to MySQL views (not raw tables).
The report contains KPI cards, maps, bar charts, tables, donut charts, and scatter plots with dynamic state filtering.
Product & Profitability Segmentation
Analyzed product performance by revenue and quantity sold to distinguish between:
High-revenue products
High-volume products
Low-profit products affecting margins
Customer Revenue Analysis
Identified top customers contributing to overall revenue and analyzed revenue concentration among a small customer base.

Dashboard Pages

Executive Overview — Sales & Profit Performance
KPI cards for Total Sales and Total Profit
State-wise sales visualization using Map and Bar chart
Profit share by state using Donut chart
Detailed state-level performance table

Product Profitability Analysis
Top products by sales revenue
Most sold products by quantity
Identification of low-profit products using conditional formatting
Product behavior analysis (Sales vs Quantity)

Customer Insights
Top customers by revenue contribution
Revenue share by customers
Customer spending table for detailed comparison
Impact and Benefits
Improved visibility into regional sales and profitability performance
Identified products that generate sales but reduce profit margins
Recognized high-value customers contributing major revenue
Reduced dashboard modeling complexity by handling data logic in SQL views
Demonstrated real-world workflow of database-driven analytics for e-commerce
Problem Statements Addressed
Which states contribute the most to sales and profit?
Which products sell more but generate low profit?
What is the difference between high-volume and high-revenue products?
How is revenue distributed among top customers?
How can SQL views simplify Power BI data modeling?

Technologies Used

Microsoft Excel — Data Cleaning and Preparation
MySQL — Relational Database Design and SQL Views
Power BI — Dashboard and Visual Analytics
DAX — KPI Calculations
Business Intelligence Concepts — Data Modeling and Reporting
