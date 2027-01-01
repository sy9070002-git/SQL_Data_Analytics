# SQL Data Analytics Project

## Overview

This project demonstrates practical SQL skills through an end-to-end analysis of sales, customers, and products. It includes database exploration, business metric calculations, sales trend analysis, product and customer segmentation, and the creation of customer and product reporting views.

The SQL scripts are organized in a numbered sequence, starting with database setup and ending with reusable reporting views.

## Project Architecture

The diagram below gives a visual overview of the project workflow, from the CSV datasets and database setup through SQL analysis and reporting.

![SQL Data Analytics Project Overview](docs/Project_Diagram.png)

## Project Structure

```text
SQL-Data-Analytics/
│
├── dataset/
│   ├── dim_customers.csv
│   ├── dim_products.csv
│   └── fact_sales.csv
│
├── scripts/
│   ├── 00_CreateDb.sql
│   ├── 01_DatabaseExploration.sql
│   ├── 02_DimensionExploration.sql
│   ├── 03_DateRangeExploration.sql
│   ├── 04_MeasuresExploration.sql
│   ├── 05_MagnitudeAnalysis.sql
│   ├── 06_RankingAnalysis.sql
│   ├── 07_ChangeOverTimeAnalysis.sql
│   ├── 08_CumulativeAnalysis.sql
│   ├── 09_PerformanceAnalysis.sql
│   ├── 10_DataSegmentation.sql
│   ├── 11_PartToWhole.sql
│   ├── 12_ReportCustomers.sql
│   └── 13_ProductReport.sql
│
├── docs/
│   └── Project_Diagram.png
│
└── README.md
```

## Tools and Technologies

- **Database:** MySQL 8.0+
- **Language:** SQL
- **SQL features:** Joins, aggregate functions, CTEs, subqueries, window functions, conditional logic, date functions, and views.

## Dataset

The `dataset/` folder contains the three CSV source files used by the project:

| File | Description |
|---|---|
| `dim_customers.csv` | Customer dimension data, such as customer identifiers and customer details. |
| `dim_products.csv` | Product dimension data, such as product identifiers, names, categories, and costs. |
| `fact_sales.csv` | Sales transaction data, such as order details, dates, products, customers, quantities, and sales amounts. |

Import these CSV files into the appropriate MySQL database tables before running the analysis scripts. Make sure the imported table and column names match the SQL queries.

## Database Tables

The scripts refer to the following tables:

| Table | Description |
|---|---|
| `fact_sales` | Sales transaction records, including order dates, products, customers, quantities, and sales amounts. |
| `dim_customers` | Customer details such as name, country, gender, and birthdate. |
| `dim_products` | Product details such as product name, category, subcategory, and cost. |

Some scripts also use the following Gold-layer tables:

- `gold_fact_sales`
- `gold_dim_customers`
- `gold_dim_products`

These tables must exist before running scripts that reference them.

## SQL Scripts and Analysis

### 1. Database Setup and Exploration

| File | Purpose |
|---|---|
| `00_CreateDb.sql` | Creates the `DBanalytics` database, selects it, checks whether the three main tables contain records, and inspects distinct sales amounts. |
| `01_DatabaseExploration.sql` | Explores database tables and their structures using `INFORMATION_SCHEMA.TABLES` and `INFORMATION_SCHEMA.COLUMNS`. |
| `02_DimensionExploration.sql` | Finds distinct customer countries and unique product categories, subcategories, and product names. |
| `03_DateRangeExploration.sql` | Finds the first and last order dates, the order history duration, and the oldest and youngest customers based on birthdate. |

### 2. Business Metrics and Exploratory Analysis

| File | Purpose |
|---|---|
| `04_MeasuresExploration.sql` | Calculates total sales, quantity, average price, orders, products, and customers. Also combines key metrics into one result using `UNION ALL`. |
| `05_MagnitudeAnalysis.sql` | Analyzes customer counts by country and gender, product counts and average cost by category, revenue by category and customer, and sold quantities by country. |
| `06_RankingAnalysis.sql` | Identifies top-revenue products, lowest-revenue products, top customers by revenue, and customers with the fewest orders. Uses ranking and window functions. |
| `07_ChangeOverTimeAnalysis.sql` | Analyzes sales, customer counts, and quantities by year and month using date functions. |
| `08_CumulativeAnalysis.sql` | Calculates yearly sales running totals and running averages of average prices using window functions. |
| `09_PerformanceAnalysis.sql` | Compares yearly product sales against each product's average sales and previous year's sales. Uses `LAG()`, `AVG() OVER()`, and `CASE`. |
| `10_DataSegmentation.sql` | Groups products into cost ranges and customers into VIP, Regular, and New segments based on spending and customer history. |
| `11_PartToWhole.sql` | Calculates each product category's sales contribution as a percentage of overall sales. |

### 3. Customer and Product Reporting

| File | Purpose |
|---|---|
| `12_ReportCustomers.sql` | Creates the `gold_report_customers` view with customer details, age groups, customer segments, orders, sales, quantity, product count, recency, lifespan, average order value, and average monthly spending. |
| `13_ProductReport.sql` | Creates the `report_products` view with product details, performance segments, sales, orders, customers, quantity, recency, lifespan, average selling price, average order revenue, and average monthly revenue. |

## SQL Concepts Demonstrated

This project provides practical examples of the following SQL concepts:

- **Database operations:** `CREATE DATABASE`, `USE`, and table metadata inspection.
- **Filtering and sorting:** `WHERE`, `DISTINCT`, and `ORDER BY`.
- **Aggregation:** `COUNT()`, `SUM()`, `AVG()`, `MIN()`, and `MAX()`.
- **Grouping:** `GROUP BY`.
- **Joins:** `LEFT JOIN`.
- **Date and time functions:** `YEAR()`, `MONTH()`, `DATE_FORMAT()`, `DATEDIFF()`, `TIMESTAMPDIFF()`, and `CURDATE()`.
- **Conditional logic:** `CASE`.
- **Common Table Expressions:** `WITH`.
- **Subqueries:** Nested queries for analysis and segmentation.
- **Window functions:** `RANK()`, `LAG()`, `ROW_NUMBER()`, `DENSE_RANK()`, `SUM() OVER()`, and `AVG() OVER()`.
- **Views:** `CREATE OR REPLACE VIEW`.
- **Combining results:** `UNION ALL`.

## How to Run the Project

### Prerequisites

1. Install MySQL Server 8.0 or later.
2. Install a MySQL client such as MySQL Workbench.
3. Prepare and load the required sales, customer, and product tables.
4. If you intend to run the Gold-layer scripts, make sure the corresponding Gold tables are available.

### Execution

1. Clone or download this repository.
2. Open MySQL Workbench and connect to your MySQL server.
3. Open the SQL files from the `scripts/` folder.
4. Run the scripts in the order shown above, after checking the database dependencies below.
5. Review the result sets produced by each analysis.
6. After creating the reporting views, query them:

```sql
SELECT * FROM gold_report_customers;
SELECT * FROM report_products;
```

## Important Database Notes

The uploaded scripts reference more than one database and table naming convention:

- `00_CreateDb.sql`, `04_MeasuresExploration.sql`, `05_MagnitudeAnalysis.sql`, `08_CumulativeAnalysis.sql`, `11_PartToWhole.sql`, and `13_ProductReport.sql` use or select `DBanalytics` / `dbanalytics`.
- `03_DateRangeExploration.sql`, `06_RankingAnalysis.sql`, `07_ChangeOverTimeAnalysis.sql`, `10_DataSegmentation.sql`, and `12_ReportCustomers.sql` use `datawarehouse` and/or Gold-layer tables.
- `01_DatabaseExploration.sql` and `02_DimensionExploration.sql` inspect the currently selected database or use the dimension tables without setting a database explicitly.
- The scripts therefore assume that the required databases and tables have already been created and populated. Creating `DBanalytics` alone does not create or load the tables.
- Before running a script, verify that its `USE` statement points to the database containing the referenced tables.
- The reporting scripts create views, not standalone physical report tables.

**Compatibility note:** The scripts use MySQL-style functions and syntax, including `TIMESTAMPDIFF()`, `DATE_FORMAT()`, `CURDATE()`, `STR_TO_DATE()`, and `CREATE OR REPLACE VIEW`. Use MySQL 8.0+ for the window-function examples.

## Learning Outcomes

By working through this project, you can practice how to:

- Explore a relational database and understand table structures.
- Calculate business KPIs from transactional data.
- Analyze sales across products, customers, countries, and time periods.
- Rank products and customers based on business performance.
- Compare performance over time.
- Segment customers and products using business rules.
- Calculate category-level contribution to total sales.
- Build reusable customer and product reporting views.

## Author

**[Sumit Yadav]**

