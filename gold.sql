create database arpit_TSV886_gold;
use arpit_TSV886_gold;
drop table arpit_TSV886_gold.dim_customer;


drop DATABASE arpit_TSV886_gold;


create table arpit_TSV886_gold.dim_customer as

select *, row_number() over(order by email) as customer_key from (select email,customer_name,city,load_timestamp as last_seen_ts ,row_number() over (partition by email order by load_timestamp desc)  as rn from arpit_TSV886_Silver.silver_table where email is not null and trim(email)<>"") abc where rn = 1
;
select * from arpit_TSV886_gold.dim_customer
;
ALTER TABLE dim_customer
MODIFY customer_key INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY (customer_key);
ALTER TABLE dim_customer
ADD CONSTRAINT uq_dim_customer_email
UNIQUE (email);
use arpit_TSV886_gold;


desc dim_customer;
DROP TABLE DIM_PRODUCTS;

 
CREATE TABLE DIM_PRODUCTS AS 
select product_name,product_category ,row_number() over(order by product_name, product_category) as product_key from arpit_TSV886_silver.silver_table where product_name is not null and product_category is not null and trim(product_name) <>"" and trim(product_category)<>"" GROUP BY PRODUCT_CATEGORY,PRODUCT_NAME;


select * from dim_products;
DESC DIM_PRODUCTS;



ALTER TABLE dim_products
ADD CONSTRAINT uq_dim_product_name
UNIQUE (product_name,product_category);

ALTER TABLE dim_products
MODIFY product_key INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY (product_key);




CREATE TABLE ARPIT_TSV886_GOLD.fact_sales (
    sales_key INT AUTO_INCREMENT PRIMARY KEY,
    order_id VARCHAR(50) NOT NULL,
    customer_key INT NOT NULL,
    product_key INT NOT NULL,
    sale_date DATE,
    quantity INT,
    unit_price DECIMAL(10, 2),
    total_amount DECIMAL(12, 2),
    load_timestamp TIMESTAMP,
    CONSTRAINT uk_fact_sales_order UNIQUE (order_id),
    CONSTRAINT fk_fact_customer
        FOREIGN KEY (customer_key)
        REFERENCES ARPIT_TSV886_GOLD.dim_customer(customer_key),
    CONSTRAINT fk_fact_product
        FOREIGN KEY (product_key)
        REFERENCES ARPIT_TSV886_GOLD.dim_products(product_key)
);


INSERT INTO ARPIT_TSV886_GOLD.fact_sales
(
    order_id,
    customer_key,
    product_key,
    sale_date,
    quantity,
    unit_price,
    total_amount,
    load_timestamp
)
SELECT
    s.order_id,
    c.customer_key,
    p.product_key,
    s.sale_date,
    s.quantity,
    s.unit_price,
    ROUND(s.quantity * s.unit_price, 2) AS total_amount,
    s.load_timestamp AS load_timestamp
FROM ARPIT_TSV886_silver.silver_table s
JOIN ARPIT_TSV886_GOLD.dim_customer c
  ON s.email = c.email
JOIN ARPIT_TSV886_GOLD.dim_products p
  ON s.product_name = p.product_name
 AND s.product_category = p.product_category
LEFT JOIN ARPIT_TSV886_GOLD.fact_sales f
  ON s.order_id = f.order_id
WHERE f.order_id IS NULL;

select * from ARPIT_TSV886_GOLD.fact_sales;






