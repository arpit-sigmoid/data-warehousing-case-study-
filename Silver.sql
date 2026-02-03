Create Database arpit_TSV886_Silver;

use arpit_TSV886_silver;

create table arpit_TSV886_silver.silver_table(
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
describe silver_table;
alter table arpit_TSV886_silver.silver_table add column source_system varchar(50);




select order_id,customer_name,case when city = 'NY' then 'NEW YORK'
when city is null||TRIM(city)=''||TRIM(city)='null'||TRIM(city)='n/a' then 'Delhi'
when  Trim(city)='Hyd'||TRIM(city)='HYD' then 'Hyderabad'
else Trim(city) 
end as city,Trim(email) as email,product_name,product_category,sale_date,quantity,unit_price,load_timestamp,source_system,ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY load_timestamp DESC) as rn  from arpit_TSV886_bronze.bronze_table where product_category !='Beauty';


create table  arpit_TSV886_silverdemo as
select * from (select order_id,customer_name,case when city = 'NY' then 'NEW YORK'
when city is null||TRIM(city)=''||TRIM(city)='null'||TRIM(city)='n/a' then 'Delhi'
when  upper(TRIM(city))='HYD' then 'Hyderabad'
else Trim(city) 
end as city,Trim(email) as email,TRIM(product_name) as product_name ,TRIM(product_category) as product_category,sale_date,quantity,unit_price,load_timestamp,source_system,ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY load_timestamp DESC) as rn  from arpit_TSV886_bronze.bronze_table where product_category !='Beauty'
) abc where rn =1;


alter table 	 arpit_TSV886_Silver.arpit_TSV886_silverdemo drop column rn;

insert into 	 arpit_TSV886_Silver.silver_table (select * from arpit_TSV886_silver.arpit_TSV886_silverdemo)


;
Drop table arpit_TSV886_Silver.arpit_TSV886_silverdemo;

select * from arpit_TSV886_Silver.silver_table;

							


