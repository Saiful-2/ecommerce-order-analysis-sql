## STEP 1: Create Database & Table ##
# 1. Create Database
CREATE DATABASE ecommerce_project;
USE ecommerce_project;

# 2. Create Table
CREATE TABLE orders (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);

## STEP 2: Import CSV ##
# Import CSV
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'D:/E-commerce Project/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
  order_id,
  customer_id,
  order_status,
  @order_purchase_timestamp,
  @order_approved_at,
  @order_delivered_carrier_date,
  @order_delivered_customer_date,
  @order_estimated_delivery_date
)
SET
order_purchase_timestamp = NULLIF(@order_purchase_timestamp, ''),
order_approved_at = NULLIF(@order_approved_at, ''),
order_delivered_carrier_date = NULLIF(@order_delivered_carrier_date, ''),
order_delivered_customer_date = NULLIF(@order_delivered_customer_date, ''),
order_estimated_delivery_date = NULLIF(@order_estimated_delivery_date, '');

# Verify import 
SELECT COUNT(*) FROM orders;
SELECT * FROM orders LIMIT 10;
--------------------------------------------------------
## STEP 3: Data Cleaning ##
# Check Missing Values
SELECT 
    COUNT(*) AS total_rows,
    COUNT(order_delivered_customer_date) AS delivered_count
FROM orders;

# Remove Invalid Rows
SET SQL_SAFE_UPDATES = 0;
DELETE FROM orders
WHERE order_purchase_timestamp IS NULL;

# Check Date Consistency
SELECT *
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;
---------------------------------------------------------
## STEP 4: ANALYSIS ##
# A. Order Trends
# Total Orders
SELECT COUNT(*) AS total_orders FROM orders;

# Orders by Status
SELECT order_status, COUNT(*) AS total
FROM orders
GROUP BY order_status
ORDER BY total DESC;

# Monthly Orders
SELECT 
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;
#################################

# B. Delivery Performance
# Delivery Time (Days)
SELECT 
    order_id,
    DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) AS delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

# Average Delivery Time
SELECT 
    AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

# On-Time vs Late
SELECT 
    CASE 
        WHEN order_delivered_customer_date <= order_estimated_delivery_date THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_orders
FROM orders
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status;

# Late Delivery %
SELECT 
    ROUND(
        SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END) 
        * 100 / COUNT(*), 2
    ) AS late_percentage
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

#####################################
# C. Process Efficiency
# Approval Time (Hours)
SELECT 
    AVG(TIMESTAMPDIFF(HOUR, order_purchase_timestamp, order_approved_at)) AS avg_approval_hours
FROM orders
WHERE order_approved_at IS NOT NULL;

# Shipping Time (Days)
SELECT 
    AVG(TIMESTAMPDIFF(DAY, order_approved_at, order_delivered_carrier_date)) AS shipping_days
FROM orders
WHERE order_delivered_carrier_date IS NOT NULL;
##############################

# D. Customer Behavior
## Orders per Customer
SELECT 
    customer_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC;

# Repeat Customers
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(*) > 1
) AS t;