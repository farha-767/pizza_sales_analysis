# Pizza Sales Analysis Using SQL

## Project Overview

This project focuses on analyzing a pizza sales database using advanced SQL queries to uncover meaningful business insights.
The analysis helps understand customer demand patterns, revenue trends, product performance, and seasonality, enabling data-driven decision-making for business growth and operational efficiency.

## Objectives

- Analyze sales performance across time (hourly, monthly)

- Identify peak demand periods

- Evaluate revenue and order trends

- Compare product categories and sizes

- Derive actionable business insights using SQL

## Dataset Description

The dataset consists of multiple CSV files representing a pizza store’s transactional data, including:

- Orders

- Order details

- Pizza types

- Pizza sizes

- Prices

- Order timestamps

Note: Currency used for price values is assumed to be consistent across the dataset (as provided).

## Tools & Technologies Used

- Database: PostgreSQL

- Query Language: SQL

- IDE: VS Code (PostgreSQL Extension)

- Data Format: CSV

- Version Control: Git & GitHub

## Database Schema

Key tables used in the project:

- orders

- order_details

- pizzas

- pizza_types

Relationships were established using primary and foreign keys to ensure data integrity.

## Analysis Performed

### 1. Hourly Demand Analysis

- Identified peak and low-demand hours

- Ranked hours based on total orders

### 2. Monthly Revenue Analysis

- Calculated total revenue per month

- Observed seasonal revenue trends

### 3. Monthly Order Trends

- Compared order volumes month-wise

- Identified high-traffic and low-traffic months

### 4. Category & Size Performance

- Revenue and order contribution by pizza category

- Profitability comparison across pizza sizes

### 5. Advanced SQL Techniques Used

- JOINs

- GROUP BY

- Aggregate functions (SUM, COUNT, AVG)

- Window functions (RANK)

- Date & time extraction

- Subqueries

## 📊 Key Insights

- Lunch (12–1 PM) and dinner (5–8 PM) are peak demand hours.

- July shows the highest revenue and order volume.

- Classic pizzas drive the highest sales volume.

- Chicken pizzas generate the highest average revenue per order.

- Medium and Large pizzas contribute the most to overall revenue.

- Demand is stable throughout the year with mild seasonality.

## 💡 Business Recommendations

- Increase staffing and inventory during peak hours.

- Promote high-margin items (Chicken pizzas, Large sizes).

- Introduce offers during low-performing months.

- Use Classic pizzas for bundles and cross-selling.


## How to Run This Project

- Install PostgreSQL

- Create a new database

- Import CSV files using COPY or pgAdmin

- Execute SQL scripts from the sql_queries folder

- Review results and insights

## 📌 Conclusion

This project demonstrates how SQL can be effectively used for real-world business analysis.
It highlights the ability to transform raw transactional data into strategic insights that support operational and revenue-driven decisions.

## Contact

Author: Fathima Farha
📧 Email: farhafathima656@gmail.com
