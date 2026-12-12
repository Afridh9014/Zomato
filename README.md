# 🍽️ Zomato Data Analysis Using SQL Server

<p align="center">
  <img src="https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" />
  <img src="https://img.shields.io/badge/Project-Data%20Analytics-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Business%20Questions-20-success?style=for-the-badge" />
</p>

<p align="center">
  <b>Transforming Food Delivery Data into Actionable Business Insights Using SQL</b>
</p>

---

## 📌 Table of Contents

- [Project Overview](#-project-overview)
- [Business Objectives](#-business-objectives)
- [Database Description](#-database-description)
- [Data Cleaning and Validation](#-data-cleaning-and-validation)
- [Tools and Technologies](#-tools-and-technologies)
- [SQL Skills Demonstrated](#-sql-skills-demonstrated)
- [Business Questions Solved](#-business-questions-solved)
- [Key Analysis Areas](#-key-analysis-areas)
- [Project Structure](#-project-structure)
- [How to Explore This Project](#-how-to-explore-this-project)
- [Learning Outcomes](#-learning-outcomes)
- [Author](#-author)

---

## 📖 Project Overview

This project involves end-to-end data analysis on a **simulated Zomato database** using Microsoft SQL Server.

The objective is to extract actionable business insights related to customers, orders, restaurants, riders, and deliveries through advanced SQL queries.

The analysis focuses on understanding customer purchasing behavior, restaurant revenue performance, order trends, delivery efficiency, rider performance, and customer retention.

By solving 20 real-world business questions, this project demonstrates how SQL can transform transactional data into meaningful insights that support business decision-making.

## 🎯 Business Objectives

- Analyze customer ordering patterns and purchasing behavior.
- Identify frequently ordered dishes and peak ordering time slots.
- Calculate Average Order Value (AOV) and Customer Lifetime Value (CLV).
- Identify high-value customers based on total spending.
- Evaluate restaurant revenue performance and cancellation rates.
- Analyze city-wise revenue and popular food items.
- Monitor monthly sales and restaurant growth trends.
- Evaluate rider delivery efficiency and earnings.
- Identify seasonal demand patterns for menu items.
- Explore customer segmentation based on spending behavior.

## 🗄️ Database Description

The project uses a simulated Zomato database containing five relational tables.

| Table | Description |
|---|---|
| `Customers` | Customer details and registration information |
| `Orders` | Order-level transactional information |
| `Deliveries` | Delivery status, delivery time, and rider details |
| `Restaurants` | Restaurant information and location |
| `Riders` | Delivery partner information |

These tables were used together to analyze customer activity, restaurant performance, order transactions, and delivery operations.

## 🧹 Data Cleaning and Validation

Before performing the analysis, initial data validation was carried out to improve data reliability.

The process included:

- Identifying NULL values in critical fields.
- Removing records with NULL values in important order columns.
- Validating fields such as `order_date`, `order_time`, `total_amount`, and `order_status`.
- Preparing the data for business-oriented SQL analysis.

## 🛠️ Tools and Technologies

<p>
  <a href="https://www.microsoft.com/en-us/sql-server" target="_blank">
    <img src="https://img.shields.io/badge/Microsoft%20SQL%20Server-CC2927?style=flat-square&logo=microsoftsqlserver&logoColor=white" />
  </a>
  <a href="https://learn.microsoft.com/en-us/sql/" target="_blank">
    <img src="https://img.shields.io/badge/SQL%20Documentation-0078D4?style=flat-square&logo=microsoft&logoColor=white" />
  </a>
  <a href="https://learn.microsoft.com/en-us/ssms/" target="_blank">
    <img src="https://img.shields.io/badge/SSMS-512BD4?style=flat-square&logo=visualstudio&logoColor=white" />
  </a>
</p>

- **Database:** Microsoft SQL Server
- **Query Language:** SQL
- **Analysis Environment:** SQL Server Management Studio (SSMS)
- **Techniques:** Data Cleaning, Data Transformation, Aggregations, CTEs, and Window Functions

## 💻 SQL Skills Demonstrated

| SQL Concept | Application |
|---|---|
| Aggregate Functions | SUM(), AVG(), COUNT() |
| GROUP BY | Customer, restaurant, city, and monthly analysis |
| ORDER BY | Ranking and sorting business results |
| WHERE and HAVING | Conditional filtering |
| JOIN Operations | Combining relational database tables |
| Subqueries | Customer and order-based comparisons |
| CASE Statements | Customer segmentation and conditional analysis |
| CTEs | Organizing complex analytical queries |
| Window Functions | Ranking, trend analysis, and comparisons |
| ROW_NUMBER() | Identifying top records |
| RANK() | Ranking restaurants and cities |
| DENSE_RANK() | Customer and business comparisons |
| LAG() | Comparing current and previous periods |
| Date Functions | Monthly, yearly, daily, and seasonal analysis |

## 🔍 Business Questions Solved

The project addresses **20 business questions** using SQL Server.

| # | Business Question | Analysis Area |
|---|---|---|
| 01 | What are the top 5 most frequently ordered dishes by a specific customer over the last year? | Customer Preferences |
| 02 | During which 2-hour intervals are the most orders placed? | Order Time Analysis |
| 03 | What is the Average Order Value (AOV) for high-frequency customers? | Customer Spending |
| 04 | Who are the high-value customers spending more than ₹100K on food orders? | Customer Segmentation |
| 05 | Which restaurants have the highest number of orders that were not successfully delivered? | Delivery Performance |
| 06 | How do restaurants rank based on their total revenue? | Restaurant Revenue |
| 07 | What is the most popular dish in each city based on order count? | City-wise Food Preferences |
| 08 | Which customers placed orders in 2023 but did not place any orders in 2024? | Customer Retention |
| 09 | How did restaurant cancellation rates change year-over-year? | Cancellation Analysis |
| 10 | What is the average delivery time for each rider? | Rider Performance |
| 11 | How has the monthly restaurant order volume changed compared with the previous month? | Monthly Growth |
| 12 | How can customers be segmented into Gold and Silver categories based on spending? | Customer Segmentation |
| 13 | What are the monthly earnings of each rider, assuming an 8% share of order revenue? | Rider Earnings |
| 14 | How can rider performance be evaluated using delivery-time-based ratings? | Delivery Efficiency |
| 15 | Which day of the week has the highest order frequency for each restaurant? | Order Frequency |
| 16 | What is the Customer Lifetime Value (CLV) based on total spending? | Customer Value |
| 17 | How do monthly sales compare with the previous month? | Sales Trends |
| 18 | Which riders have the lowest and highest average delivery times? | Rider Efficiency |
| 19 | Which menu items experience seasonal demand spikes? | Seasonal Analysis |
| 20 | How do cities rank based on total revenue? | City Revenue Ranking |

## 📈 Key Analysis Areas

### 👥 Customer Analytics
- Identified frequently ordered dishes for individual customers.
- Calculated Average Order Value for high-frequency customers.
- Identified high-value customers based on spending.
- Segmented customers into Gold and Silver categories.
- Calculated Customer Lifetime Value.
- Identified customers who stopped ordering in the following year.

### 🍴 Restaurant Analytics
- Ranked restaurants based on revenue.
- Identified restaurants with unsuccessful deliveries.
- Evaluated year-over-year cancellation rates.
- Analyzed monthly restaurant growth.
- Identified the most popular dishes across cities.

### 🚴 Delivery and Rider Analytics
- Calculated average delivery time for each rider.
- Evaluated rider performance using delivery-time-based ratings.
- Estimated monthly rider earnings using an 8% share of order revenue.
- Compared riders based on average delivery efficiency.

### 📅 Sales and Demand Analytics
- Identified peak ordering time slots.
- Analyzed daily order frequency.
- Compared monthly sales trends.
- Identified seasonal demand spikes for menu items.
- Ranked cities based on total revenue.

## 📊 Key Business Insights

Based on the results documented in the project report:

- **Customer Preferences:** Frequently ordered dishes vary by customer, providing insights into individual food preferences.
- **Ordering Patterns:** Analyzed order distribution across 2-hour intervals to identify peak ordering periods.
- **Customer Value:** Identified high-value customers using spending thresholds and calculated customer lifetime value.
- **Restaurant Performance:** Ranked restaurants based on revenue and identified restaurants with unsuccessful deliveries.
- **Geographical Insights:** Compared popular dishes and revenue performance across cities.
- **Customer Retention:** Identified customers who ordered in 2023 but did not place orders in 2024.
- **Delivery Performance:** Evaluated rider efficiency using average delivery times and delivery-based ratings.
- **Sales Trends:** Compared monthly sales with previous periods and explored seasonal demand patterns.

## 📁 Project Structure

```text
Zomato/
│
├── dataset/
│
├── queries/
│
├── report/
│   └── Zomato_SQL_Data_Analysis_Report.pdf
│
└── README.md
```

## 🚀 How to Explore This Project

1. Explore the database structure and understand the five relational tables.
2. Review the data cleaning and validation process.
3. Explore the SQL queries used to solve the 20 business questions.
4. Examine the query results and screenshots in the project report.
5. Review the business insights derived from the analysis.

📄 **[View Zomato SQL Data Analysis Project Report](report/Zomato_SQL_Data_Analysis_Report.pdf)**

📂 **[Explore Project Repository](https://github.com/Afridh9014/Zomato)**

## 🎓 Learning Outcomes

Through this project, I gained practical experience in:

- Working with relational databases using SQL Server.
- Cleaning and validating transactional data.
- Writing complex SQL queries using joins and subqueries.
- Applying CTEs and window functions to analytical problems.
- Performing customer segmentation and revenue analysis.
- Evaluating delivery and operational performance.
- Analyzing monthly, yearly, and seasonal trends.
- Translating SQL results into meaningful business insights.

## 👨‍💻 Author

**Afridh Khan Pathan**

Aspiring Data Analyst | SQL | Python | Excel | Power BI

<p>
  <a href="https://github.com/Afridh9014">
    <img src="https://img.shields.io/badge/GitHub-Profile-181717?style=for-the-badge&logo=github" />
  </a>
</p>

---

<p align="center">
  <b>⭐ If you find this project useful, consider giving it a star!</b>
</p>
