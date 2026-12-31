/*
===============================================================================
Cumulative Analysis
===============================================================================
Purpose:
    - Calculate running totals and moving averages.
    - Track sales performance over time.
    - Identify long-term trends.

SQL Functions Used:
    - Window Functions: SUM() OVER(), AVG() OVER()
===============================================================================
*/
USE dbanalytics;
SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER (ORDER BY order_date) AS running_total_sales,
    AVG(avg_price) OVER (ORDER BY order_date) AS moving_average_price
FROM (
    SELECT
        STR_TO_DATE(CONCAT(order_year, '-01-01'),'%Y-%m-%d') AS order_date,
        SUM(sales_amount) AS total_sales,
        AVG(price) AS avg_price
     FROM (SELECT
            YEAR(order_date) AS order_year,
            sales_amount,
            price
        FROM fact_sales
        WHERE order_date IS NOT NULL
    ) AS yearly_data
      GROUP BY order_year
) AS yearly_summary
ORDER BY order_date;