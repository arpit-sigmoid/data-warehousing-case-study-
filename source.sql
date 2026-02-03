create database raw_sales;
use raw_sales;

create table raw_sales.sales_raw_sources1(
order_id VARCHAR(20) , 
customer_name VARCHAR(100)
,

city VARCHAR(50)
,

email VARCHAR(100)
,

product_name VARCHAR(100)
,

product_category VARCHAR(50)
,

sale_date DATE
,

quantity INT
,

unit_price DECIMAL(10,2)
,

load_timestamp TIMESTAMP);



CREATE TABLE raw_sales.sales_raw_sources2 (
    order_id VARCHAR(20) , 
customer_name VARCHAR(100)
,

city VARCHAR(50)
,

email VARCHAR(100)
,

product_name VARCHAR(100)
,

product_category VARCHAR(50)
,

sale_date DATE
,

quantity INT
,

unit_price DECIMAL(10,2)
,

load_timestamp TIMESTAMP);

show tables;

select * from raw_sales.sales_raw_sources1;
select * from raw_sales.sales_raw_sources2;
