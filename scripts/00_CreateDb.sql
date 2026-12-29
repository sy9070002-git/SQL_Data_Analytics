/*
-- Create DBanalytics
--import table from
   1 .fact_sales
   2.dim_products
   3.dim_customers
--check if table in imported or not.
*/

create database DBanalytics;
use DBanalytics;
select count(*) from fact_sales;
select count(*) from dim_products;
select count(*) from dim_customers;
select distinct sales_amount from fact_sales;