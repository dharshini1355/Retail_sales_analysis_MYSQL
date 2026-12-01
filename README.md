# Retail_sales_analysis_MYSQL

A data analytics project using **MySQL** to explore retail sales data, analyze customer purchasing behaviour, identify sales trends, and generate meaningful business insights.

## 🎯 Project Objective

The goal of this project is to transform raw retail transaction data into useful business insights using SQL. The analysis focuses on sales performance, customer behaviour, product categories, monthly revenue, and transaction patterns.

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL
- CSV Dataset

## 📂 Dataset Overview

The dataset contains transaction-level retail sales information, including:

- Transaction details and date/time
- Customer ID, gender, and age
- Product categories
- Unit price and quantity
- Cost of goods sold (COGS)
- Total sales amount

## ⚙️ Project Process

1. Created the `retail_sales` table using SQL.
2. Imported the CSV dataset using MySQL Workbench Import Wizard.
3. Inspected the dataset and identified missing values.
4. Cleaned incomplete records and standardized gender values.
5. Performed business-oriented SQL analysis.
6. Interpreted the results to identify sales and customer trends.

## 🔍 Business Questions Explored

- What were the sales on November 5, 2022?
- Which Clothing transactions had a quantity greater than 2 during November 2022?
- What are the total sales and transaction counts by product category?
- What is the average age of customers purchasing Beauty products?
- Which transactions had total sales greater than 1,000?
- How do transaction counts vary by gender and category?
- Which month had the highest sales in each year?
- Who are the top five customers by total sales?
- How many unique customers purchased from each category?
- Which time-of-day shift has the highest transaction activity?

## 📈 Key Business Insights

| Analysis | Finding |
|---|---|
| Highest Revenue Category | Electronics – 313,810 |
| Average Age (Beauty Customers) | 40.39 years |
| Top Spending Customer | Customer ID 3 – 38,440 |
| Best-Selling Month | December (2022 and 2023) |
| Highest Transaction Shift | Evening |
| Highest Customer Reach | Clothing – 149 unique customers |

## 💡 Business Value

- Supports sales performance evaluation across product categories.
- Helps understand customer demographics and purchasing patterns.
- Identifies valuable customers for retention strategies.
- Helps recognize seasonal sales trends for inventory planning.
- Provides insights into busy transaction periods for operational planning.
- Supports data-driven marketing and business decisions.

## 🧠 SQL Skills Demonstrated

`SELECT` · `WHERE` · `ORDER BY` · `GROUP BY` · `HAVING` · `SUM()` · `AVG()` · `COUNT()` · `ROUND()` · `DISTINCT` · `CASE WHEN` · `CTE` · `RANK()` · `PARTITION BY` · Data Cleaning · NULL Handling

## 📁 Repository Structure

```text
Retail-Sales-Analysis-SQL/
│
├── README.md
├── retail_sales_analysis.sql
└── dataset.csv
```

## 🏁 Conclusion

This project strengthened my practical SQL skills by applying data cleaning, aggregation, filtering, CTEs, and window functions to real-world business questions.

It demonstrates how SQL can be used to analyze retail data and convert transactional records into actionable business insights.

---

**Project Category:** Data Analytics  
**Database:** MySQL  
**Author:** Raja Dharshini R
