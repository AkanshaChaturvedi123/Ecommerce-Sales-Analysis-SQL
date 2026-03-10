CREATE DATABASE ecommerce_project;

USE ecommerce_project;

CREATE TABLE ecommerce_sales (
order_id INT,
customer_name VARCHAR(100),
city VARCHAR(50),
product_name VARCHAR(100),
category VARCHAR(50),
order_date DATE,
quantity INT,
price INT,
total_amount INT
);

LOAD DATA INFILE 'C:/Program Files/MySQL/MySQL Server 8.0/Uploads/ecommerce_sales_500_rows.csv'
INTO TABLE ecommerce_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM ecommerce_sales
LIMIT 10;

-- Total revenue
SELECT SUM(total_amount) AS total_revenue
FROM ecommerce_sales;

-- Sales by category
SELECT category,
SUM(total_amount) AS revenue
FROM ecommerce_sales
GROUP BY category
ORDER BY revenue DESC;

-- Top products
SELECT product_name,
SUM(quantity) AS total_sold
FROM ecommerce_sales
GROUP BY product_name
ORDER BY total_sold DESC;

-- Top customers
SELECT customer_name,
SUM(total_amount) AS total_spent
FROM ecommerce_sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;

SELECT *
FROM ecommerce_sales
INTO OUTFILE 'C:/Program Files/MySQL/MySQL Server 8.0/Uploads/ecommerce_sales_rows.csv'
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n';


SHOW VARIABLES LIKE 'secure_file_priv';

