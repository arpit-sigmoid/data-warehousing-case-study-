create database arpit_TSV886_bronze;
use arpit_TSV886_bronze;
drop database arpit_TSV886_bronze;


-- use raw_sales;

create table arpit_TSV886_bronze.bronze_table(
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






show tables ;
describe bronze_table;
alter table bronze_table add column source_system varchar(50);

INSERT INTO BRONZE_TABLE ((SELECT *,'flikart'  as source_system FROM raw_sales.sales_raw_sources1)
union
(select *,'amazon' as source_system from raw_sales.sales_raw_sources2)
);

select * from arpit_TSV886_bronze.bronze_table;

