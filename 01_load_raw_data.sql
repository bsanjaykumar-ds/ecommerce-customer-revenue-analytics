-- Run with: mysql --local-infile=1 -u root -p
-- First: SET GLOBAL local_infile = 1;  (replace the path below with your folder)
CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

DROP TABLE IF EXISTS raw_locations;
CREATE TABLE raw_locations (
  location_id VARCHAR(120),
  city VARCHAR(120),
  state VARCHAR(120),
  region VARCHAR(120)
);
LOAD DATA LOCAL INFILE 'C:/ecommerce/data/locations.csv' INTO TABLE raw_locations
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES;
SELECT COUNT(*) AS locations_rows FROM raw_locations;  -- expect 38

DROP TABLE IF EXISTS raw_customers;
CREATE TABLE raw_customers (
  customer_id VARCHAR(120),
  first_name VARCHAR(120),
  last_name VARCHAR(120),
  gender VARCHAR(120),
  age VARCHAR(120),
  email VARCHAR(120),
  signup_date VARCHAR(120),
  location_id VARCHAR(120),
  acquisition_channel VARCHAR(120)
);
LOAD DATA LOCAL INFILE 'C:/ecommerce/data/customers.csv' INTO TABLE raw_customers
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES;
SELECT COUNT(*) AS customers_rows FROM raw_customers;  -- expect 5262

DROP TABLE IF EXISTS raw_products;
CREATE TABLE raw_products (
  product_id VARCHAR(120),
  product_name VARCHAR(120),
  category VARCHAR(120),
  sub_category VARCHAR(120),
  brand VARCHAR(120),
  cost_price VARCHAR(120),
  list_price VARCHAR(120),
  launch_date VARCHAR(120)
);
LOAD DATA LOCAL INFILE 'C:/ecommerce/data/products.csv' INTO TABLE raw_products
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES;
SELECT COUNT(*) AS products_rows FROM raw_products;  -- expect 200

DROP TABLE IF EXISTS raw_orders;
CREATE TABLE raw_orders (
  order_id VARCHAR(120),
  customer_id VARCHAR(120),
  order_date VARCHAR(120),
  order_status VARCHAR(120),
  shipping_location_id VARCHAR(120),
  sales_channel VARCHAR(120),
  delivery_date VARCHAR(120)
);
LOAD DATA LOCAL INFILE 'C:/ecommerce/data/orders.csv' INTO TABLE raw_orders
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES;
SELECT COUNT(*) AS orders_rows FROM raw_orders;  -- expect 18924

DROP TABLE IF EXISTS raw_order_items;
CREATE TABLE raw_order_items (
  order_item_id VARCHAR(120),
  order_id VARCHAR(120),
  product_id VARCHAR(120),
  quantity VARCHAR(120),
  unit_price VARCHAR(120),
  discount_pct VARCHAR(120)
);
LOAD DATA LOCAL INFILE 'C:/ecommerce/data/order_items.csv' INTO TABLE raw_order_items
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES;
SELECT COUNT(*) AS order_items_rows FROM raw_order_items;  -- expect 35166

DROP TABLE IF EXISTS raw_payments;
CREATE TABLE raw_payments (
  payment_id VARCHAR(120),
  order_id VARCHAR(120),
  payment_date VARCHAR(120),
  payment_method VARCHAR(120),
  payment_status VARCHAR(120),
  amount VARCHAR(120)
);
LOAD DATA LOCAL INFILE 'C:/ecommerce/data/payments.csv' INTO TABLE raw_payments
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES;
SELECT COUNT(*) AS payments_rows FROM raw_payments;  -- expect 19018
