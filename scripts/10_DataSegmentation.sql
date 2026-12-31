/*
===============================================================================
Data Segmentation Analysis
===============================================================================
Purpose:
    - Group data into meaningful categories.
    - Segment products based on cost.
    - Segment customers based on spending behavior.

SQL Functions Used:
    - CASE
    - GROUP BY
    - DATEDIFF()
    - TIMESTAMPDIFF()
===============================================================================
*/

USE datawarehouse;


-- 1. Segment products into cost ranges
-- Count how many products fall into each segment

WITH product_segments AS (
    SELECT
        product_key,
        product_name,
        cost,

        CASE
            WHEN cost < 100 THEN 'Below 100'
            WHEN cost BETWEEN 100 AND 500 THEN '100-500'
            WHEN cost BETWEEN 501 AND 1000 THEN '501-1000'
            ELSE 'Above 1000'
        END AS cost_range

    FROM gold_dim_products
)

SELECT
    cost_range,
    COUNT(product_key) AS total_products
FROM product_segments
GROUP BY cost_range
ORDER BY total_products DESC;


-- 2. Segment customers based on spending behavior
/*
    VIP:
        At least 12 months of history and spending > 5000.

    Regular:
        At least 12 months of history and spending <= 5000.

    New:
        Customer history < 12 months.
*/

WITH customer_spending AS (

    SELECT
        c.customer_key,
        SUM(f.sales_amount) AS total_spending,
        MIN(f.order_date) AS first_order,
        MAX(f.order_date) AS last_order,

        TIMESTAMPDIFF(
            MONTH,
            MIN(f.order_date),
            MAX(f.order_date)
        ) AS lifespan

    FROM gold_fact_sales f

    LEFT JOIN gold_dim_customers c
        ON f.customer_key = c.customer_key

    GROUP BY c.customer_key
)

SELECT
    customer_segment,
    COUNT(customer_key) AS total_customers

FROM (
    SELECT
        customer_key,

        CASE
            WHEN lifespan >= 12 AND total_spending > 5000
                THEN 'VIP'

            WHEN lifespan >= 12 AND total_spending <= 5000
                THEN 'Regular'

            ELSE 'New'
        END AS customer_segment

    FROM customer_spending
) AS segmented_customers

GROUP BY customer_segment
ORDER BY total_customers DESC;