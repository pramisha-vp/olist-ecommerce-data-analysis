CREATE DATABASE olist_ecommerce;
USE olist_ecommerce;
USE olist_ecommerce;

CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);
SELECT COUNT(*) FROM orders;
USE olist_ecommerce;

TRUNCATE TABLE orders;
SELECT VERSION();
SHOW GLOBAL VARIABLES LIKE 'local_infile';
USE olist_ecommerce;

CREATE TABLE orders_staging (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp VARCHAR(30),
    order_approved_at VARCHAR(30),
    order_delivered_carrier_date VARCHAR(30),
    order_delivered_customer_date VARCHAR(30),
    order_estimated_delivery_date VARCHAR(30)
);

LOAD DATA LOCAL INFILE 'C:/Users/prami/Downloads/olist_cleaned_datasets/orders.csv'
INTO TABLE orders_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
SELECT COUNT(*) 
FROM orders_staging;

INSERT INTO orders (
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
)
SELECT
    order_id,
    customer_id,
    order_status,
    STR_TO_DATE(NULLIF(order_purchase_timestamp, ''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(order_approved_at, ''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(order_delivered_carrier_date, ''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(order_delivered_customer_date, ''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(order_estimated_delivery_date, ''), '%Y-%m-%d %H:%i:%s')
FROM orders_staging;
SELECT COUNT(*) FROM orders;
CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id)
);
SELECT
    COUNT(*) AS Total_Orders,
    SUM(order_approved_at IS NULL) AS Missing_Approved_Date,
    SUM(order_delivered_carrier_date IS NULL) AS Missing_Carrier_Date,
    SUM(order_delivered_customer_date IS NULL) AS Missing_Delivery_Date
FROM orders;

CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id)
);

CREATE TABLE order_items_staging (
    order_id VARCHAR(50),
    order_item_id VARCHAR(20),
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date VARCHAR(30),
    price VARCHAR(30),
    freight_value VARCHAR(30)
);

LOAD DATA LOCAL INFILE 'C:/Users/prami/Downloads/olist_cleaned_datasets/order_items.csv'
INTO TABLE order_items_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO order_items (
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
)
SELECT
    order_id,
    CAST(order_item_id AS UNSIGNED),
    product_id,
    seller_id,
    STR_TO_DATE(shipping_limit_date, '%Y-%m-%d %H:%i:%s'),
    CAST(price AS DECIMAL(10,2)),
    CAST(freight_value AS DECIMAL(10,2))
FROM order_items_staging;

SELECT COUNT(*) AS Total_Order_Items
FROM order_items;
CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix VARCHAR(5),
    customer_city VARCHAR(100),
    customer_state VARCHAR(5)
);
CREATE TABLE customers_staging (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix VARCHAR(10),
    customer_city VARCHAR(100),
    customer_state VARCHAR(5)
);

LOAD DATA LOCAL INFILE 'C:/Users/prami/Downloads/olist_cleaned_datasets/customers.csv'
INTO TABLE customers_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO customers (
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
)
SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
FROM customers_staging;
SELECT COUNT(*) AS Total_Customers
FROM customers;

CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g DECIMAL(10,2),
    product_length_cm DECIMAL(10,2),
    product_height_cm DECIMAL(10,2),
    product_width_cm DECIMAL(10,2),
    product_category_name_english VARCHAR(100)
);

CREATE TABLE products_staging (
    product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_lenght VARCHAR(30),
    product_description_lenght VARCHAR(30),
    product_photos_qty VARCHAR(30),
    product_weight_g VARCHAR(30),
    product_length_cm VARCHAR(30),
    product_height_cm VARCHAR(30),
    product_width_cm VARCHAR(30),
    product_category_name_english VARCHAR(100)
);

LOAD DATA LOCAL INFILE 'C:/Users/prami/Downloads/olist_cleaned_datasets/products.csv'
INTO TABLE products_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO products (
    product_id,
    product_category_name,
    product_name_lenght,
    product_description_lenght,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm,
    product_category_name_english
)
SELECT
    product_id,
    NULLIF(product_category_name, ''),
    CAST(CAST(NULLIF(product_name_lenght, '') AS DECIMAL(10,2)) AS UNSIGNED),
    CAST(CAST(NULLIF(product_description_lenght, '') AS DECIMAL(10,2)) AS UNSIGNED),
    CAST(CAST(NULLIF(product_photos_qty, '') AS DECIMAL(10,2)) AS UNSIGNED),
    CAST(NULLIF(product_weight_g, '') AS DECIMAL(10,2)),
    CAST(NULLIF(product_length_cm, '') AS DECIMAL(10,2)),
    CAST(NULLIF(product_height_cm, '') AS DECIMAL(10,2)),
    CAST(NULLIF(product_width_cm, '') AS DECIMAL(10,2)),
    NULLIF(product_category_name_english, '')
FROM products_staging;

SELECT COUNT(*) AS Total_Products
FROM products;

CREATE TABLE sellers (
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(5),
    seller_city VARCHAR(100),
    seller_state VARCHAR(5)
);
CREATE TABLE sellers_staging (
    seller_id VARCHAR(50),
    seller_zip_code_prefix VARCHAR(10),
    seller_city VARCHAR(100),
    seller_state VARCHAR(5)
);

LOAD DATA LOCAL INFILE 'C:/Users/prami/Downloads/olist_cleaned_datasets/sellers.csv'
INTO TABLE sellers_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO sellers (
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
)
SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
FROM sellers_staging;
SELECT COUNT(*) AS Total_Sellers
FROM sellers;

CREATE TABLE payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value DECIMAL(10,2),
    PRIMARY KEY (order_id, payment_sequential)
);
CREATE TABLE payments_staging (
    order_id VARCHAR(50),
    payment_sequential VARCHAR(20),
    payment_type VARCHAR(30),
    payment_installments VARCHAR(20),
    payment_value VARCHAR(30)
);

LOAD DATA LOCAL INFILE 'C:/Users/prami/Downloads/olist_cleaned_datasets/payments.csv'
INTO TABLE payments_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO payments (
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
)
SELECT
    order_id,
    CAST(CAST(payment_sequential AS DECIMAL(10,2)) AS UNSIGNED),
    payment_type,
    CAST(CAST(NULLIF(payment_installments, '') AS DECIMAL(10,2)) AS UNSIGNED),
    CAST(payment_value AS DECIMAL(10,2))
FROM payments_staging;

SELECT
    COUNT(*) AS Total_Payments,
    SUM(payment_installments IS NULL) AS Missing_Installments
FROM payments;

CREATE TABLE reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME,
    PRIMARY KEY (review_id, order_id)
);

CREATE TABLE reviews_staging (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score VARCHAR(20),
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date VARCHAR(30),
    review_answer_timestamp VARCHAR(30)
);

LOAD DATA LOCAL INFILE 'C:/Users/prami/Downloads/olist_cleaned_datasets/reviews.csv'
INTO TABLE reviews_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO reviews (
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
)
SELECT
    review_id,
    order_id,
    CAST(review_score AS UNSIGNED),
    NULLIF(review_comment_title, ''),
    NULLIF(review_comment_message, ''),
    STR_TO_DATE(review_creation_date, '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(review_answer_timestamp, ''), '%Y-%m-%d %H:%i:%s')
FROM reviews_staging;

SELECT
    COUNT(*) AS Total_Reviews,
    SUM(review_answer_timestamp IS NULL) AS Missing_Answer_Timestamp
FROM reviews;

CREATE TABLE geolocation_lookup (
    geolocation_zip_code_prefix VARCHAR(5) PRIMARY KEY,
    latitude DECIMAL(10,7),
    longitude DECIMAL(10,7),
    state VARCHAR(5)
);

CREATE TABLE geolocation_lookup_staging (
    geolocation_zip_code_prefix VARCHAR(10),
    latitude VARCHAR(30),
    longitude VARCHAR(30),
    state VARCHAR(5)
);

LOAD DATA LOCAL INFILE 'C:/Users/prami/Downloads/olist_cleaned_datasets/geolocation_lookup.csv'
INTO TABLE geolocation_lookup_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
INSERT INTO geolocation_lookup (
    geolocation_zip_code_prefix,
    latitude,
    longitude,
    state
)
SELECT
    geolocation_zip_code_prefix,
    CAST(ROUND(CAST(latitude AS DECIMAL(12,9)), 7) AS DECIMAL(10,7)),
    CAST(ROUND(CAST(longitude AS DECIMAL(12,9)), 7) AS DECIMAL(10,7)),
    state
FROM geolocation_lookup_staging;

INSERT INTO geolocation_lookup (
    geolocation_zip_code_prefix,
    latitude,
    longitude,
    state
)
SELECT
    geolocation_zip_code_prefix,
    CAST(ROUND(CAST(latitude AS DECIMAL(12,9)), 7) AS DECIMAL(10,7)),
    CAST(ROUND(CAST(longitude AS DECIMAL(12,9)), 7) AS DECIMAL(10,7)),
    state
FROM geolocation_lookup_staging;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT geolocation_zip_code_prefix) AS Unique_Postal_Codes,
    SUM(latitude IS NULL) AS Missing_Latitude,
    SUM(longitude IS NULL) AS Missing_Longitude,
    SUM(latitude NOT BETWEEN -90 AND 90) AS Invalid_Latitude,
    SUM(longitude NOT BETWEEN -180 AND 180) AS Invalid_Longitude,
    SUM(CHAR_LENGTH(geolocation_zip_code_prefix) != 5) AS Invalid_Postal_Codes
FROM geolocation_lookup;

CREATE TABLE order_features_staging (
    order_id VARCHAR(50),
    Total_Items VARCHAR(20),
    Total_Item_Value VARCHAR(30),
    Total_Freight VARCHAR(30),
    Total_Order_Value VARCHAR(30),
    order_purchase_timestamp VARCHAR(30),
    order_delivered_customer_date VARCHAR(30),
    order_estimated_delivery_date VARCHAR(30),
    Delivery_Days VARCHAR(20),
    Delivery_Status VARCHAR(30),
    Total_Payment VARCHAR(30),
    Payment_Count VARCHAR(20),
    Payment_Methods VARCHAR(20),
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_city VARCHAR(100),
    customer_state VARCHAR(5),
    Average_Review_Score VARCHAR(20),
    Review_Count VARCHAR(20),
    Customer_Total_Orders VARCHAR(20),
    Repeat_Customer VARCHAR(10),
    Purchase_Year VARCHAR(10),
    Purchase_Month VARCHAR(10),
    Purchase_Month_Name VARCHAR(20),
    Purchase_Year_Month VARCHAR(10)
);
DESCRIBE order_features_staging;

LOAD DATA LOCAL INFILE 'C:/Users/prami/Downloads/olist_cleaned_datasets/order_features.csv'
INTO TABLE order_features_staging
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) AS Total_Rows
FROM order_features_staging;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT order_id) AS Unique_Order_IDs,
    SUM(order_id IS NULL OR TRIM(order_id) = '') AS Missing_Order_IDs
FROM order_features_staging;

SELECT
    Total_Items,
    Total_Item_Value,
    Total_Freight,
    Total_Order_Value,
    order_purchase_timestamp,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    Delivery_Days,
    Delivery_Status,
    Total_Payment,
    Payment_Count,
    Payment_Methods,
    Average_Review_Score,
    Review_Count,
    Customer_Total_Orders,
    Repeat_Customer,
    Purchase_Year,
    Purchase_Month,
    Purchase_Month_Name,
    Purchase_Year_Month
FROM order_features_staging
LIMIT 5;

SELECT
    SUM(NULLIF(TRIM(order_purchase_timestamp), '') IS NULL)
        AS Missing_Purchase_Date,

    SUM(NULLIF(TRIM(order_delivered_customer_date), '') IS NULL)
        AS Missing_Delivery_Date,

    SUM(NULLIF(TRIM(Delivery_Days), '') IS NULL)
        AS Missing_Delivery_Days,

    SUM(NULLIF(TRIM(Total_Payment), '') IS NULL)
        AS Missing_Payment,

    SUM(NULLIF(TRIM(Payment_Count), '') IS NULL)
        AS Missing_Payment_Count,

    SUM(NULLIF(TRIM(Payment_Methods), '') IS NULL)
        AS Missing_Payment_Methods,

    SUM(NULLIF(TRIM(Average_Review_Score), '') IS NULL)
        AS Missing_Review_Score,

    SUM(NULLIF(TRIM(Review_Count), '') IS NULL)
        AS Missing_Review_Count

FROM order_features_staging;

SELECT
    Delivery_Status,
    Repeat_Customer,
    COUNT(*) AS Total_Orders
FROM order_features_staging
GROUP BY Delivery_Status, Repeat_Customer
ORDER BY Delivery_Status, Repeat_Customer;

SELECT
    MIN(CAST(Total_Items AS DECIMAL(10,2))) AS Min_Items,
    MIN(CAST(Total_Item_Value AS DECIMAL(12,2))) AS Min_Item_Value,
    MIN(CAST(Total_Freight AS DECIMAL(12,2))) AS Min_Freight,
    MIN(CAST(Total_Order_Value AS DECIMAL(12,2))) AS Min_Order_Value,
    MIN(CAST(Delivery_Days AS DECIMAL(10,2))) AS Min_Delivery_Days,
    MIN(CAST(Average_Review_Score AS DECIMAL(4,2))) AS Min_Review_Score,
    MAX(CAST(Average_Review_Score AS DECIMAL(4,2))) AS Max_Review_Score,
    MIN(CAST(Customer_Total_Orders AS DECIMAL(10,2))) AS Min_Customer_Orders,
    MAX(CAST(Customer_Total_Orders AS DECIMAL(10,2))) AS Max_Customer_Orders
FROM order_features_staging;

SELECT
    Average_Review_Score,
    COUNT(*) AS Total_Orders
FROM order_features_staging
WHERE Average_Review_Score IS NOT NULL
  AND TRIM(Average_Review_Score) != ''
GROUP BY Average_Review_Score
ORDER BY Average_Review_Score;

SELECT
    SUM(TRIM(Average_Review_Score) = '') AS Blank_Scores,
    SUM(
        TRIM(Average_Review_Score) != ''
        AND TRIM(Average_Review_Score) NOT REGEXP '^[0-9]+([.][0-9]+)?$'
    ) AS Invalid_Scores,
    SUM(
        TRIM(Average_Review_Score) != ''
        AND CAST(Average_Review_Score AS DECIMAL(4,2)) NOT BETWEEN 1 AND 5
    ) AS Out_Of_Range_Scores
FROM order_features_staging;

SELECT
    SUM(CAST(Total_Items AS DECIMAL(10,2)) !=
        FLOOR(CAST(Total_Items AS DECIMAL(10,2)))) AS Invalid_Total_Items,

    SUM(CAST(Payment_Count AS DECIMAL(10,2)) !=
        FLOOR(CAST(Payment_Count AS DECIMAL(10,2)))) AS Invalid_Payment_Count,

    SUM(CAST(Payment_Methods AS DECIMAL(10,2)) !=
        FLOOR(CAST(Payment_Methods AS DECIMAL(10,2)))) AS Invalid_Payment_Methods,

    SUM(CAST(Review_Count AS DECIMAL(10,2)) !=
        FLOOR(CAST(Review_Count AS DECIMAL(10,2)))) AS Invalid_Review_Count,

    SUM(CAST(Customer_Total_Orders AS DECIMAL(10,2)) !=
        FLOOR(CAST(Customer_Total_Orders AS DECIMAL(10,2)))) AS Invalid_Customer_Orders,

    SUM(CAST(Purchase_Year AS DECIMAL(10,2)) !=
        FLOOR(CAST(Purchase_Year AS DECIMAL(10,2)))) AS Invalid_Year,

    SUM(CAST(Purchase_Month AS DECIMAL(10,2)) !=
        FLOOR(CAST(Purchase_Month AS DECIMAL(10,2)))) AS Invalid_Month

FROM order_features_staging;

SELECT
    SUM(CAST(Total_Item_Value AS DECIMAL(12,2)) < 0) AS Negative_Item_Values,
    SUM(CAST(Total_Freight AS DECIMAL(12,2)) < 0) AS Negative_Freight,
    SUM(CAST(Total_Order_Value AS DECIMAL(12,2)) < 0) AS Negative_Order_Values,
    SUM(CASE WHEN TRIM(Total_Payment) != ''
             AND CAST(Total_Payment AS DECIMAL(12,2)) < 0
             THEN 1 ELSE 0 END) AS Negative_Payments,
    SUM(CASE WHEN TRIM(Payment_Count) != ''
             AND CAST(Payment_Count AS DECIMAL(10,2)) < 1
             THEN 1 ELSE 0 END) AS Invalid_Payment_Counts,
    SUM(CASE WHEN TRIM(Payment_Methods) != ''
             AND CAST(Payment_Methods AS DECIMAL(10,2)) < 1
             THEN 1 ELSE 0 END) AS Invalid_Payment_Methods
FROM order_features_staging;

SELECT
    SUM(
        TRIM(order_purchase_timestamp) NOT REGEXP
        '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
    ) AS Invalid_Purchase_Dates,

    SUM(
        TRIM(order_delivered_customer_date) != ''
        AND TRIM(order_delivered_customer_date) NOT REGEXP
        '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
    ) AS Invalid_Delivery_Dates,

    SUM(
        TRIM(order_estimated_delivery_date) != ''
        AND TRIM(order_estimated_delivery_date) NOT REGEXP
        '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
    ) AS Invalid_Estimated_Dates

FROM order_features_staging;

SELECT
    COUNT(*) AS Delivered_Orders,
    SUM(
        CAST(Delivery_Days AS DECIMAL(10,2))
        != DATEDIFF(
            STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s'),
            STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s')
        )
    ) AS Delivery_Days_Mismatches,
    SUM(
        TRIM(Delivery_Days) = ''
        AND TRIM(order_delivered_customer_date) != ''
    ) AS Missing_Delivery_Days_For_Delivered_Orders
FROM order_features_staging
WHERE TRIM(order_delivered_customer_date) != '';

SELECT
    order_id,
    order_purchase_timestamp,
    order_delivered_customer_date,
    Delivery_Days,
    DATEDIFF(
        STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s'),
        STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s')
    ) AS MySQL_Delivery_Days
FROM order_features_staging
WHERE TRIM(order_delivered_customer_date) != ''
AND CAST(Delivery_Days AS DECIMAL(10,2)) !=
    DATEDIFF(
        STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s'),
        STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s')
    )
LIMIT 10;

SELECT
    COUNT(*) AS Delivered_Orders,
    SUM(
        CAST(Delivery_Days AS DECIMAL(10,2))
        != FLOOR(
            TIMESTAMPDIFF(
                SECOND,
                STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s'),
                STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
            ) / 86400
        )
    ) AS Elapsed_Days_Mismatches
FROM order_features_staging
WHERE TRIM(order_delivered_customer_date) != '';

SELECT
    SUM(
        Delivery_Status = 'On Time'
        AND TRIM(order_delivered_customer_date) != ''
        AND DATE(STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s'))
            > DATE(STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d'))
    ) AS Incorrect_On_Time,

    SUM(
        Delivery_Status = 'Late'
        AND TRIM(order_delivered_customer_date) != ''
        AND DATE(STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s'))
            <= DATE(STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d'))
    ) AS Incorrect_Late,

    SUM(
        Delivery_Status = 'Not Delivered'
        AND TRIM(order_delivered_customer_date) != ''
    ) AS Not_Delivered_With_Delivery_Date,

    SUM(
        Delivery_Status != 'Not Delivered'
        AND TRIM(order_delivered_customer_date) = ''
    ) AS Delivered_Status_Without_Delivery_Date

FROM order_features_staging;

SELECT
    order_id,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    Delivery_Days,
    Delivery_Status
FROM order_features_staging
WHERE Delivery_Status = 'Late'
  AND DATE(
      STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
  ) <= DATE(
      STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d')
  )
LIMIT 10;

SELECT
    SUM(
        Delivery_Status = 'Late'
        AND STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
            > STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d')
    ) AS Correct_Late,

    SUM(
        Delivery_Status = 'On Time'
        AND STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
            <= STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d')
    ) AS Correct_On_Time
FROM order_features_staging
WHERE TRIM(order_delivered_customer_date) != '';

SELECT
    COUNT(*) AS Total_Orders,
    COUNT(DISTINCT o.customer_id) AS Unique_Customer_IDs,
    SUM(c.customer_id IS NULL) AS Unmatched_Customers
FROM order_features_staging o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id;
    
    SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        o.customer_unique_id != c.customer_unique_id
    ) AS Mismatched_Customer_IDs,
    SUM(
        o.customer_unique_id IS NULL
        OR c.customer_unique_id IS NULL
    ) AS Missing_Customer_Unique_IDs
FROM order_features_staging o
INNER JOIN customers c
    ON o.customer_id = c.customer_id;
    
    SELECT
    COUNT(*) AS Total_Feature_Orders,
    COUNT(DISTINCT o.order_id) AS Unique_Order_IDs,
    SUM(ord.order_id IS NULL) AS Unmatched_Orders
FROM order_features_staging o
LEFT JOIN orders ord
    ON o.order_id = ord.order_id;
    
SELECT
    COUNT(*) AS Total_Orders,
    SUM(o.customer_id != ord.customer_id) AS Mismatched_Customers,
    SUM(o.customer_id IS NULL OR ord.customer_id IS NULL) AS Missing_Customer_IDs
FROM order_features_staging o
INNER JOIN orders ord
    ON o.order_id = ord.order_id;
    
SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        STR_TO_DATE(o.order_purchase_timestamp, '%Y-%m-%d %H:%i:%s')
        != ord.order_purchase_timestamp
    ) AS Mismatched_Purchase_Timestamps,
    SUM(
        ord.order_purchase_timestamp IS NULL
    ) AS Missing_Original_Timestamps
FROM order_features_staging o
INNER JOIN orders ord
    ON o.order_id = ord.order_id;    
WITH item_totals AS (
    SELECT
        order_id,
        COUNT(*) AS Calculated_Items,
        SUM(price) AS Calculated_Item_Value,
        SUM(freight_value) AS Calculated_Freight
    FROM order_items
    GROUP BY order_id
)
SELECT
    COUNT(*) AS Total_Orders,
    SUM(o.Total_Items != i.Calculated_Items) AS Item_Count_Mismatches,
    SUM(ABS(
        CAST(o.Total_Item_Value AS DECIMAL(12,2))
        - i.Calculated_Item_Value
    ) > 0.01) AS Item_Value_Mismatches,
    SUM(ABS(
        CAST(o.Total_Freight AS DECIMAL(12,2))
        - i.Calculated_Freight
    ) > 0.01) AS Freight_Mismatches
FROM order_features_staging o
INNER JOIN item_totals i
    ON o.order_id = i.order_id;   
SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        ABS(
            CAST(Total_Order_Value AS DECIMAL(12,2))
            -
            (
                CAST(Total_Item_Value AS DECIMAL(12,2))
                +
                CAST(Total_Freight AS DECIMAL(12,2))
            )
        ) > 0.01
    ) AS Order_Value_Mismatches
FROM order_features_staging;    

WITH payment_totals AS (
    SELECT
        order_id,
        SUM(payment_value) AS Calculated_Payment
    FROM payments
    GROUP BY order_id
)
SELECT
    COUNT(*) AS Total_Orders,
    SUM(p.order_id IS NULL) AS Orders_Without_Payment,
    SUM(
        p.order_id IS NOT NULL
        AND ABS(
            CAST(o.Total_Payment AS DECIMAL(12,2))
            - p.Calculated_Payment
        ) > 0.01
    ) AS Payment_Mismatches
FROM order_features_staging o
LEFT JOIN payment_totals p
    ON o.order_id = p.order_id;
    
    WITH payment_counts AS (
    SELECT
        order_id,
        COUNT(*) AS Calculated_Payment_Count
    FROM payments
    GROUP BY order_id
)
SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        p.order_id IS NULL
    ) AS Orders_Without_Payment,
    SUM(
        p.order_id IS NOT NULL
        AND CAST(o.Payment_Count AS DECIMAL(10,2))
            != p.Calculated_Payment_Count
    ) AS Payment_Count_Mismatches
FROM order_features_staging o
LEFT JOIN payment_counts p
    ON o.order_id = p.order_id;
    
WITH payment_methods AS (
    SELECT
        order_id,
        COUNT(DISTINCT payment_type) AS Calculated_Payment_Methods
    FROM payments
    GROUP BY order_id
)
SELECT
    COUNT(*) AS Total_Orders,
    SUM(p.order_id IS NULL) AS Orders_Without_Payment,
    SUM(
        p.order_id IS NOT NULL
        AND CAST(o.Payment_Methods AS DECIMAL(10,2))
            != p.Calculated_Payment_Methods
    ) AS Payment_Method_Mismatches
FROM order_features_staging o
LEFT JOIN payment_methods p
    ON o.order_id = p.order_id;   
    
WITH review_totals AS (
    SELECT
        order_id,
        COUNT(*) AS Calculated_Review_Count,
        AVG(review_score) AS Calculated_Average_Score
    FROM reviews
    GROUP BY order_id
)
SELECT
    COUNT(*) AS Total_Matched_Orders,
    SUM(
        r.order_id IS NULL
    ) AS Orders_Without_Reviews,
    SUM(
        r.order_id IS NOT NULL
        AND CAST(o.Review_Count AS DECIMAL(10,2))
            != r.Calculated_Review_Count
    ) AS Review_Count_Mismatches,
    SUM(
        r.order_id IS NOT NULL
        AND ABS(
            CAST(o.Average_Review_Score AS DECIMAL(4,2))
            - r.Calculated_Average_Score
        ) > 0.01
    ) AS Average_Score_Mismatches
FROM order_features_staging o
LEFT JOIN review_totals r
    ON o.order_id = r.order_id;    
    
WITH customer_order_counts AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS Calculated_Total_Orders
    FROM orders o
    INNER JOIN customers c
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        CAST(f.Customer_Total_Orders AS UNSIGNED)
        != c.Calculated_Total_Orders
    ) AS Order_Count_Mismatches
FROM order_features_staging f
INNER JOIN customer_order_counts c
    ON f.customer_unique_id = c.customer_unique_id;    
    
SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        Repeat_Customer = 'Yes'
        AND CAST(Customer_Total_Orders AS UNSIGNED) <= 1
    ) AS Incorrect_Repeat_Labels,
    SUM(
        Repeat_Customer = 'No'
        AND CAST(Customer_Total_Orders AS UNSIGNED) > 1
    ) AS Incorrect_New_Customer_Labels,
    SUM(
        Repeat_Customer NOT IN ('Yes', 'No')
    ) AS Invalid_Labels
FROM order_features_staging;   

SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        CAST(Purchase_Year AS UNSIGNED)
        != YEAR(STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s'))
    ) AS Year_Mismatches,
    SUM(
        CAST(Purchase_Month AS UNSIGNED)
        != MONTH(STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s'))
    ) AS Month_Mismatches,
    SUM(
        Purchase_Year_Month
        != DATE_FORMAT(
            STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s'),
            '%Y-%m'
        )
    ) AS Year_Month_Mismatches
FROM order_features_staging; 

SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        LOWER(TRIM(Purchase_Month_Name))
        != LOWER(
            MONTHNAME(
                STR_TO_DATE(
                    CONCAT('2020-', LPAD(Purchase_Month, 2, '0'), '-01'),
                    '%Y-%m-%d'
                )
            )
        )
    ) AS Month_Name_Mismatches
FROM order_features_staging;

SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        NOT (o.customer_city <=> c.customer_city)
    ) AS City_Mismatches,
    SUM(
        NOT (o.customer_state <=> c.customer_state)
    ) AS State_Mismatches
FROM order_features_staging o
INNER JOIN customers c
    ON o.customer_id = c.customer_id;
SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        NOT (
            STR_TO_DATE(
                NULLIF(TRIM(f.order_delivered_customer_date), ''),
                '%Y-%m-%d %H:%i:%s'
            ) <=> ord.order_delivered_customer_date
        )
    ) AS Delivery_Date_Mismatches,
    SUM(
        NOT (
            STR_TO_DATE(
                NULLIF(TRIM(f.order_estimated_delivery_date), ''),
                '%Y-%m-%d'
            ) <=> DATE(ord.order_estimated_delivery_date)
        )
    ) AS Estimated_Date_Mismatches
FROM order_features_staging f
INNER JOIN orders ord
    ON f.order_id = ord.order_id;
    
SELECT
    COUNT(*) AS Delivered_Orders,
    SUM(
        CAST(f.Delivery_Days AS DECIMAL(10,2))
        != FLOOR(
            TIMESTAMPDIFF(
                SECOND,
                ord.order_purchase_timestamp,
                ord.order_delivered_customer_date
            ) / 86400
        )
    ) AS Delivery_Days_Mismatches
FROM order_features_staging f
INNER JOIN orders ord
    ON f.order_id = ord.order_id
WHERE ord.order_delivered_customer_date IS NOT NULL;    

SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        Delivery_Status = 'On Time'
        AND order_delivered_customer_date != ''
        AND STR_TO_DATE(
            order_delivered_customer_date,
            '%Y-%m-%d %H:%i:%s'
        ) > STR_TO_DATE(
            order_estimated_delivery_date,
            '%Y-%m-%d'
        )
    ) AS Incorrect_On_Time,
    SUM(
        Delivery_Status = 'Late'
        AND order_delivered_customer_date != ''
        AND STR_TO_DATE(
            order_delivered_customer_date,
            '%Y-%m-%d %H:%i:%s'
        ) <= STR_TO_DATE(
            order_estimated_delivery_date,
            '%Y-%m-%d'
        )
    ) AS Incorrect_Late,
    SUM(
        Delivery_Status = 'Not Delivered'
        AND order_delivered_customer_date != ''
    ) AS Incorrect_Not_Delivered
FROM order_features_staging;

SELECT
    Delivery_Status,
    COUNT(*) AS Total_Orders
FROM order_features_staging
GROUP BY Delivery_Status
ORDER BY Delivery_Status;

SELECT
    SUM(CAST(Total_Items AS DECIMAL(10,2)) < 1) AS Invalid_Item_Count,
    SUM(CAST(Total_Item_Value AS DECIMAL(12,2)) < 0) AS Negative_Item_Value,
    SUM(CAST(Total_Freight AS DECIMAL(12,2)) < 0) AS Negative_Freight,
    SUM(CAST(Total_Order_Value AS DECIMAL(12,2)) < 0) AS Negative_Order_Value,
    SUM(
        NULLIF(TRIM(Delivery_Days), '') IS NOT NULL
        AND CAST(Delivery_Days AS DECIMAL(10,2)) < 0
    ) AS Negative_Delivery_Days,
    SUM(
        NULLIF(TRIM(Average_Review_Score), '') IS NOT NULL
        AND CAST(Average_Review_Score AS DECIMAL(4,2)) NOT BETWEEN 1 AND 5
    ) AS Invalid_Review_Scores,
    SUM(CAST(Customer_Total_Orders AS UNSIGNED) < 1) AS Invalid_Customer_Order_Count
FROM order_features_staging;

CREATE TABLE order_features (
    order_id VARCHAR(50) PRIMARY KEY,
    Total_Items INT NOT NULL,
    Total_Item_Value DECIMAL(12,2) NOT NULL,
    Total_Freight DECIMAL(12,2) NOT NULL,
    Total_Order_Value DECIMAL(12,2) NOT NULL,
    order_purchase_timestamp DATETIME NOT NULL,
    order_delivered_customer_date DATETIME NULL,
    order_estimated_delivery_date DATE NULL,
    Delivery_Days INT NULL,
    Delivery_Status VARCHAR(30) NOT NULL,
    Total_Payment DECIMAL(12,2) NULL,
    Payment_Count INT NULL,
    Payment_Methods INT NULL,
    customer_id VARCHAR(50) NOT NULL,
    customer_unique_id VARCHAR(50) NOT NULL,
    customer_city VARCHAR(100),
    customer_state VARCHAR(5),
    Average_Review_Score DECIMAL(4,2) NULL,
    Review_Count INT NULL,
    Customer_Total_Orders INT NOT NULL,
    Repeat_Customer VARCHAR(5) NOT NULL,
    Purchase_Year INT NOT NULL,
    Purchase_Month INT NOT NULL,
    Purchase_Month_Name VARCHAR(20) NOT NULL,
    Purchase_Year_Month VARCHAR(7) NOT NULL
);

DESCRIBE order_features;

INSERT INTO order_features (
    order_id,
    Total_Items,
    Total_Item_Value,
    Total_Freight,
    Total_Order_Value,
    order_purchase_timestamp,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    Delivery_Days,
    Delivery_Status,
    Total_Payment,
    Payment_Count,
    Payment_Methods,
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state,
    Average_Review_Score,
    Review_Count,
    Customer_Total_Orders,
    Repeat_Customer,
    Purchase_Year,
    Purchase_Month,
    Purchase_Month_Name,
    Purchase_Year_Month
)
SELECT
    order_id,
    CAST(Total_Items AS UNSIGNED),
    CAST(Total_Item_Value AS DECIMAL(12,2)),
    CAST(Total_Freight AS DECIMAL(12,2)),
    CAST(Total_Order_Value AS DECIMAL(12,2)),
    STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(TRIM(order_delivered_customer_date), ''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(TRIM(order_estimated_delivery_date), ''), '%Y-%m-%d'),
    CAST(NULLIF(TRIM(Delivery_Days), '') AS DECIMAL(10,2)),
    Delivery_Status,
    CAST(NULLIF(TRIM(Total_Payment), '') AS DECIMAL(12,2)),
    CAST(NULLIF(TRIM(Payment_Count), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(Payment_Methods), '') AS DECIMAL(10,2)),
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state,
    CAST(NULLIF(TRIM(Average_Review_Score), '') AS DECIMAL(4,2)),
    CAST(NULLIF(TRIM(Review_Count), '') AS DECIMAL(10,2)),
    CAST(Customer_Total_Orders AS UNSIGNED),
    Repeat_Customer,
    CAST(Purchase_Year AS UNSIGNED),
    CAST(Purchase_Month AS UNSIGNED),
    Purchase_Month_Name,
    Purchase_Year_Month
FROM order_features_staging;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT order_id) AS Unique_Order_IDs,
    SUM(order_id IS NULL) AS Missing_Order_IDs
FROM order_features;

SELECT
    SUM(order_delivered_customer_date IS NULL) AS Missing_Delivery_Dates,
    SUM(Delivery_Days IS NULL) AS Missing_Delivery_Days,
    SUM(Total_Payment IS NULL) AS Missing_Payments,
    SUM(Payment_Count IS NULL) AS Missing_Payment_Counts,
    SUM(Payment_Methods IS NULL) AS Missing_Payment_Methods,
    SUM(Average_Review_Score IS NULL) AS Missing_Review_Scores,
    SUM(Review_Count IS NULL) AS Missing_Review_Counts
FROM order_features;


SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        f.Total_Item_Value !=
        CAST(s.Total_Item_Value AS DECIMAL(12,2))
    ) AS Item_Value_Mismatches,
    SUM(
        f.Total_Freight !=
        CAST(s.Total_Freight AS DECIMAL(12,2))
    ) AS Freight_Mismatches,
    SUM(
        f.Total_Order_Value !=
        CAST(s.Total_Order_Value AS DECIMAL(12,2))
    ) AS Order_Value_Mismatches
FROM order_features f
INNER JOIN order_features_staging s
    ON f.order_id = s.order_id;
    
SELECT
    COUNT(*) AS Total_Order_Items,
    SUM(o.order_id IS NULL) AS Missing_Orders,
    SUM(p.product_id IS NULL) AS Missing_Products,
    SUM(s.seller_id IS NULL) AS Missing_Sellers
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
LEFT JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN sellers s
    ON oi.seller_id = s.seller_id;   
    
SELECT
    COUNT(*) AS Total_Payment_Records,
    SUM(o.order_id IS NULL) AS Missing_Orders
FROM payments p
LEFT JOIN orders o
    ON p.order_id = o.order_id;    
    
SELECT
    COUNT(*) AS Total_Review_Records,
    SUM(o.order_id IS NULL) AS Missing_Orders
FROM reviews r
LEFT JOIN orders o
    ON r.order_id = o.order_id;    
    
SELECT 'orders' AS Table_Name, COUNT(*) AS Total_Rows FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL
SELECT 'geolocation_lookup', COUNT(*) FROM geolocation_lookup
UNION ALL
SELECT 'order_features', COUNT(*) FROM order_features;  





#Question 1: What is the overall sales performance of the Olist business?
SELECT
    COUNT(*) AS Total_Orders,
    COUNT(DISTINCT customer_unique_id) AS Unique_Customers,
    ROUND(SUM(Total_Item_Value), 2) AS Total_Item_Revenue,
    ROUND(SUM(Total_Freight), 2) AS Total_Freight_Revenue,
    ROUND(SUM(Total_Order_Value), 2) AS Total_Order_Value,
    ROUND(AVG(Total_Order_Value), 2) AS Average_Order_Value
FROM order_features;


#Question: How does the business's sales revenue change month by month?
SELECT
    Purchase_Year_Month,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Total_Order_Value), 2) AS Monthly_Revenue,
    ROUND(AVG(Total_Order_Value), 2) AS Average_Order_Value
FROM order_features
GROUP BY Purchase_Year_Month
ORDER BY Purchase_Year_Month;


#Question: How much did total revenue and order volume change between 2017 and 2018?

SELECT
    Purchase_Year,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Total_Order_Value), 2) AS Annual_Revenue,
    ROUND(AVG(Total_Order_Value), 2) AS Average_Order_Value
FROM order_features
WHERE Purchase_Year IN (2017, 2018)
GROUP BY Purchase_Year
ORDER BY Purchase_Year;

#Question 4 – Monthly Revenue Ranking
WITH Monthly_Sales AS (
    SELECT
        Purchase_Year_Month,
        COUNT(*) AS Total_Orders,
        SUM(Total_Order_Value) AS Monthly_Revenue
    FROM order_features
    GROUP BY Purchase_Year_Month
)
SELECT
    Purchase_Year_Month,
    Total_Orders,
    ROUND(Monthly_Revenue, 2) AS Monthly_Revenue,
    DENSE_RANK() OVER (
        ORDER BY Monthly_Revenue DESC
    ) AS Revenue_Rank
FROM Monthly_Sales
ORDER BY Revenue_Rank;

#Question 5 – Revenue Contribution by Order Components

SELECT
    ROUND(SUM(Total_Item_Value), 2) AS Item_Revenue,
    ROUND(SUM(Total_Freight), 2) AS Freight_Revenue,
    ROUND(SUM(Total_Order_Value), 2) AS Total_Revenue,
    ROUND(
        SUM(Total_Item_Value) * 100 /
        SUM(Total_Order_Value), 2
    ) AS Item_Revenue_Percentage,
    ROUND(
        SUM(Total_Freight) * 100 /
        SUM(Total_Order_Value), 2
    ) AS Freight_Revenue_Percentage
FROM order_features;


#Question 6 – Top Revenue-Generating Product Categories
SELECT
    COALESCE(p.product_category_name_english, 'Unknown') AS Product_Category,
    COUNT(*) AS Total_Items_Sold,
    COUNT(DISTINCT oi.order_id) AS Total_Orders,
    ROUND(SUM(oi.price), 2) AS Item_Revenue,
    ROUND(AVG(oi.price), 2) AS Average_Item_Price
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    COALESCE(p.product_category_name_english, 'Unknown')
ORDER BY Item_Revenue DESC
LIMIT 15;

#Question 7 – Which categories have the highest average order value?
WITH Order_Category AS (
    SELECT
        oi.order_id,
        COALESCE(p.product_category_name_english, 'Unknown') AS Product_Category,
        SUM(oi.price) AS Category_Order_Value
    FROM order_items oi
    INNER JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY
        oi.order_id,
        COALESCE(p.product_category_name_english, 'Unknown')
)
SELECT
    Product_Category,
    COUNT(*) AS Orders_Containing_Category,
    ROUND(SUM(Category_Order_Value), 2) AS Total_Category_Revenue,
    ROUND(AVG(Category_Order_Value), 2) AS Average_Category_Order_Value
FROM Order_Category
GROUP BY Product_Category
ORDER BY Average_Category_Order_Value DESC
LIMIT 15;


#Question 8 – Which individual products generate the highest revenue?

SELECT
    oi.product_id,
    p.product_category_name_english AS Product_Category,
    COUNT(*) AS Items_Sold,
    COUNT(DISTINCT oi.order_id) AS Total_Orders,
    ROUND(SUM(oi.price), 2) AS Total_Item_Revenue,
    ROUND(AVG(oi.price), 2) AS Average_Item_Price
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    oi.product_id,
    p.product_category_name_english
ORDER BY Total_Item_Revenue DESC
LIMIT 10;

#Question 9 – Which categories have the highest and lowest sales volume?

SELECT
    COALESCE(p.product_category_name_english, 'Unknown') AS Product_Category,
    COUNT(*) AS Total_Items_Sold,
    COUNT(DISTINCT oi.order_id) AS Total_Orders,
    ROUND(SUM(oi.price), 2) AS Total_Item_Revenue
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    COALESCE(p.product_category_name_english, 'Unknown')
ORDER BY Total_Items_Sold DESC;


#Question 10 – Which categories generate the highest revenue per item?
SELECT
    COALESCE(p.product_category_name_english, 'Unknown') AS Product_Category,
    COUNT(*) AS Items_Sold,
    ROUND(SUM(oi.price), 2) AS Total_Item_Revenue,
    ROUND(AVG(oi.price), 2) AS Average_Item_Price
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    COALESCE(p.product_category_name_english, 'Unknown')
HAVING COUNT(*) >= 100
ORDER BY Average_Item_Price DESC;

#Question 11: How many customers are one-time buyers versus repeat buyers, and what percentage of customers do repeat buyers represent?
SELECT
    Repeat_Customer,
    COUNT(DISTINCT customer_unique_id) AS Total_Customers,
    ROUND(
        COUNT(DISTINCT customer_unique_id) * 100.0 /
        (SELECT COUNT(DISTINCT customer_unique_id)
         FROM order_features),
        2
    ) AS Customer_Percentage,
    COUNT(*) AS Actual_Orders
FROM order_features
GROUP BY Repeat_Customer
ORDER BY Repeat_Customer;

#Question 12 – How many orders does each repeat customer place?
WITH customer_frequency AS (
    SELECT DISTINCT
        customer_unique_id,
        Customer_Total_Orders
    FROM order_features
)
SELECT
    Customer_Total_Orders,
    COUNT(*) AS Total_Customers,
    SUM(Customer_Total_Orders) AS Total_Orders
FROM customer_frequency
WHERE Customer_Total_Orders > 1
GROUP BY Customer_Total_Orders
ORDER BY Customer_Total_Orders;

SELECT
    Repeat_Customer,
    COUNT(*) AS Order_Rows,
    COUNT(DISTINCT customer_unique_id) AS Unique_Customers,
    SUM(
        CASE
            WHEN (Repeat_Customer = 'Yes' AND Customer_Total_Orders <= 1)
              OR (Repeat_Customer = 'No' AND Customer_Total_Orders > 1)
            THEN 1
            ELSE 0
        END
    ) AS Flag_Mismatch_Rows
FROM order_features
GROUP BY Repeat_Customer
ORDER BY Repeat_Customer;

SELECT
    customer_unique_id,
    COUNT(*) AS Actual_Order_Rows,
    MAX(Customer_Total_Orders) AS Recorded_Customer_Orders
FROM order_features
WHERE Repeat_Customer = 'Yes'
GROUP BY customer_unique_id
HAVING COUNT(*) <> MAX(Customer_Total_Orders)
ORDER BY customer_unique_id;


#Q13 – Which states have the highest number of customers and orders?
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS Total_Customers,
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(Total_Order_Value), 2) AS Total_Revenue,
    ROUND(AVG(Total_Order_Value), 2) AS Average_Order_Value
FROM order_features
GROUP BY customer_state
ORDER BY Total_Revenue DESC

#Q14 – Which states have the highest average customer spending?
WITH customer_spending AS (
    SELECT
        customer_state,
        customer_unique_id,
        SUM(Total_Order_Value) AS Customer_Total_Spending
    FROM order_features
    GROUP BY
        customer_state,
        customer_unique_id
)
SELECT
    customer_state,
    COUNT(*) AS Total_Customers,
    ROUND(SUM(Customer_Total_Spending), 2) AS Total_Revenue,
    ROUND(AVG(Customer_Total_Spending), 2) AS Average_Customer_Spending
FROM customer_spending
GROUP BY customer_state
ORDER BY Average_Customer_Spending DESC;

#Q15 – Which customers contribute the most revenue?
SELECT
    customer_unique_id,
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(Total_Order_Value), 2) AS Total_Spending,
    ROUND(AVG(Total_Order_Value), 2) AS Average_Order_Value
FROM order_features
GROUP BY customer_unique_id
ORDER BY Total_Spending DESC
LIMIT 10;

#Q16 – Which payment methods are most frequently used?
SELECT
    payment_type,
    COUNT(*) AS Total_Payment_Records,
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(payment_value), 2) AS Total_Payment_Value,
    ROUND(AVG(payment_value), 2) AS Average_Payment_Value
FROM payments
GROUP BY payment_type
ORDER BY Total_Payment_Records DESC;

#Q17 – How does payment value vary across payment methods?
SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(payment_value), 2) AS Total_Payment_Value,
    ROUND(AVG(payment_value), 2) AS Avg_Payment_Record,
    ROUND(
        SUM(payment_value) / COUNT(DISTINCT order_id),
        2
    ) AS Avg_Payment_Per_Order
FROM payments
GROUP BY payment_type
ORDER BY Avg_Payment_Per_Order DESC;


#Q18 – What is the distribution of payment installments?
SELECT
    payment_installments,
    COUNT(*) AS Total_Payment_Records,
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(payment_value), 2) AS Total_Payment_Value,
    ROUND(AVG(payment_value), 2) AS Avg_Payment_Value
FROM payments
WHERE payment_installments IS NOT NULL
GROUP BY payment_installments
ORDER BY payment_installments;

#Q19 – What percentage of orders are delivered on time versus late?
SELECT
    Delivery_Status,
    COUNT(*) AS Total_Orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM order_features),
        2
    ) AS Order_Percentage,
    ROUND(AVG(Delivery_Days), 2) AS Avg_Delivery_Days
FROM order_features
GROUP BY Delivery_Status
ORDER BY Total_Orders DESC;

#Q20 – Which states experience the longest average delivery times?
SELECT
    customer_state,
    COUNT(*) AS Delivered_Orders,
    ROUND(AVG(Delivery_Days), 2) AS Avg_Delivery_Days
FROM order_features
WHERE Delivery_Status IN ('On Time', 'Late')
GROUP BY customer_state
ORDER BY Avg_Delivery_Days DESC;

#Q21 – How does actual delivery time compare with the estimated delivery date?
SELECT
    COUNT(*) AS Delivered_Orders,

    SUM(
        CASE
            WHEN DATE(order_delivered_customer_date)
                 < order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS Early_Deliveries,

    SUM(
        CASE
            WHEN DATE(order_delivered_customer_date)
                 = order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS On_Promised_Date,

    SUM(
        CASE
            WHEN DATE(order_delivered_customer_date)
                 > order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS Late_Deliveries,

    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_estimated_delivery_date
            )
        ),
        2
    ) AS Avg_Days_Difference

FROM order_features
WHERE order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;
  
#Q22 – Which months experience the highest delivery delays?
SELECT
    Purchase_Year_Month,
    COUNT(*) AS Delivered_Orders,
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_estimated_delivery_date
            )
        ),
        2
    ) AS Avg_Days_Difference,
    SUM(
        CASE
            WHEN DATE(order_delivered_customer_date)
                 > order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS Late_Orders
FROM order_features
WHERE order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY Purchase_Year_Month
ORDER BY Avg_Days_Difference DESC;  

#Q23How do customers rate their shopping experience overall?
SELECT
    review_score,
    COUNT(*) AS Review_Records,
    COUNT(DISTINCT order_id) AS Orders_With_Reviews,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM reviews),
        2
    ) AS Review_Percentage
FROM reviews
GROUP BY review_score
ORDER BY review_score DESC;


#Q24 – Which product categories receive the highest and lowest review scores?
WITH order_reviews AS (
    SELECT
        order_id,
        AVG(review_score) AS Average_Review_Score
    FROM reviews
    GROUP BY order_id
),

order_categories AS (
    SELECT DISTINCT
        oi.order_id,
        COALESCE(
            p.product_category_name_english,
            'Unknown'
        ) AS Product_Category
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
),

category_reviews AS (
    SELECT
        oc.Product_Category,
        oc.order_id,
        r.Average_Review_Score
    FROM order_categories oc
    JOIN order_reviews r
        ON oc.order_id = r.order_id
)

SELECT
    Product_Category,
    COUNT(DISTINCT order_id) AS Reviewed_Orders,
    ROUND(AVG(Average_Review_Score), 2) AS Average_Review_Score
FROM category_reviews
GROUP BY Product_Category
HAVING COUNT(DISTINCT order_id) >= 100
ORDER BY Average_Review_Score DESC;



#Q25 – Does delivery performance affect customer satisfaction?
WITH order_reviews AS (
    SELECT
        order_id,
        AVG(review_score) AS Average_Review_Score,
        COUNT(*) AS Review_Records
    FROM reviews
    GROUP BY order_id
),

delivery_reviews AS (
    SELECT
        o.order_id,
        r.Average_Review_Score,
        r.Review_Records,
        CASE
            WHEN o.order_delivered_customer_date IS NULL
                THEN 'Not Delivered'
            WHEN DATE(o.order_delivered_customer_date)
                 < o.order_estimated_delivery_date
                THEN 'Early'
            WHEN DATE(o.order_delivered_customer_date)
                 = o.order_estimated_delivery_date
                THEN 'On Promised Date'
            WHEN DATE(o.order_delivered_customer_date)
                 > o.order_estimated_delivery_date
                THEN 'Late'
            ELSE 'Unknown'
        END AS Delivery_Performance
    FROM order_features o
    JOIN order_reviews r
        ON o.order_id = r.order_id
)

SELECT
    Delivery_Performance,
    COUNT(*) AS Reviewed_Orders,
    SUM(Review_Records) AS Total_Review_Records,
    ROUND(AVG(Average_Review_Score), 2) AS Average_Review_Score
FROM delivery_reviews
GROUP BY Delivery_Performance
ORDER BY Average_Review_Score DESC;


#Q26 – Which sellers generate the highest revenue?
SELECT
    oi.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(*) AS Total_Items_Sold,
    COUNT(DISTINCT oi.order_id) AS Total_Orders,
    ROUND(SUM(oi.price), 2) AS Total_Item_Revenue,
    ROUND(AVG(oi.price), 2) AS Average_Item_Price
FROM order_items oi
JOIN sellers s
    ON oi.seller_id = s.seller_id
GROUP BY
    oi.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY Total_Item_Revenue DESC
LIMIT 15;


#Q27 – Which sellers have the best delivery performance?
WITH seller_orders AS (
    SELECT DISTINCT
        seller_id,
        order_id
    FROM order_items
)

SELECT
    so.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(*) AS Delivered_Orders,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                SECOND,
                o.order_purchase_timestamp,
                o.order_delivered_customer_date
            ) / 86400.0
        ), 2
    ) AS Avg_Delivery_Days,

    SUM(
        CASE
            WHEN DATE(o.order_delivered_customer_date)
                 > o.order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS Late_Orders,

    ROUND(
        SUM(
            CASE
                WHEN DATE(o.order_delivered_customer_date)
                     > o.order_estimated_delivery_date
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Late_Delivery_Percentage

FROM seller_orders so
JOIN orders o
    ON so.order_id = o.order_id
JOIN sellers s
    ON so.seller_id = s.seller_id

WHERE o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY
    so.seller_id,
    s.seller_city,
    s.seller_state

HAVING COUNT(*) >= 100

ORDER BY Late_Delivery_Percentage ASC
LIMIT 15;
  
    
        
                
                
        
    
            
                
        
       





#Q28 – Which sellers receive the highest customer review scores?
WITH order_reviews AS (
    SELECT
        order_id,
        AVG(review_score) AS Average_Review_Score
    FROM reviews
    GROUP BY order_id
),

seller_orders AS (
    SELECT DISTINCT
        seller_id,
        order_id
    FROM order_items
),

seller_reviews AS (
    SELECT
        so.seller_id,
        r.order_id,
        r.Average_Review_Score
    FROM seller_orders so
    JOIN order_reviews r
        ON so.order_id = r.order_id
)

SELECT
    sr.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT sr.order_id) AS Reviewed_Orders,
    ROUND(AVG(sr.Average_Review_Score), 2) AS Average_Review_Score
FROM seller_reviews sr
JOIN sellers s
    ON sr.seller_id = s.seller_id
GROUP BY
    sr.seller_id,
    s.seller_city,
    s.seller_state
HAVING COUNT(DISTINCT sr.order_id) >= 100
ORDER BY Average_Review_Score DESC
LIMIT 15;

#Q29 – Which seller locations generate the highest sales?
SELECT
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT s.seller_id) AS Total_Sellers,
    COUNT(*) AS Total_Items_Sold,
    COUNT(DISTINCT oi.order_id) AS Total_Orders,
    ROUND(SUM(oi.price), 2) AS Total_Item_Revenue,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT s.seller_id),
        2
    ) AS Average_Revenue_Per_Seller
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_city,
    s.seller_state
HAVING COUNT(DISTINCT s.seller_id) >= 5
ORDER BY Total_Item_Revenue DESC
LIMIT 15;


#Q30 – Which sellers perform well across sales, delivery and customer satisfaction?
WITH seller_orders AS (
    SELECT DISTINCT
        seller_id,
        order_id
    FROM order_items
),

seller_sales AS (
    SELECT
        seller_id,
        COUNT(DISTINCT order_id) AS Total_Orders,
        COUNT(*) AS Total_Items_Sold,
        ROUND(SUM(price), 2) AS Total_Item_Revenue
    FROM order_items
    GROUP BY seller_id
),

seller_delivery AS (
    SELECT
        so.seller_id,
        COUNT(*) AS Delivered_Orders,

        ROUND(
            AVG(
                TIMESTAMPDIFF(
                    SECOND,
                    o.order_purchase_timestamp,
                    o.order_delivered_customer_date
                ) / 86400.0
            ), 2
        ) AS Avg_Delivery_Days,

        SUM(
            CASE
                WHEN DATE(o.order_delivered_customer_date)
                     > o.order_estimated_delivery_date
                THEN 1 ELSE 0
            END
        ) AS Late_Orders,

        ROUND(
            SUM(
                CASE
                    WHEN DATE(o.order_delivered_customer_date)
                         > o.order_estimated_delivery_date
                    THEN 1 ELSE 0
                END
            ) * 100.0 / COUNT(*),
            2
        ) AS Late_Delivery_Percentage

    FROM seller_orders so
    JOIN orders o
        ON so.order_id = o.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
    GROUP BY so.seller_id
),

order_reviews AS (
    SELECT
        order_id,
        AVG(review_score) AS Average_Review_Score
    FROM reviews
    GROUP BY order_id
),

seller_satisfaction AS (
    SELECT
        so.seller_id,
        COUNT(*) AS Reviewed_Orders,
        ROUND(AVG(r.Average_Review_Score), 2)
            AS Average_Review_Score
    FROM seller_orders so
    JOIN order_reviews r
        ON so.order_id = r.order_id
    GROUP BY so.seller_id
)

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    ss.Total_Orders,
    ss.Total_Item_Revenue,
    sd.Avg_Delivery_Days,
    sd.Late_Delivery_Percentage,
    sat.Average_Review_Score,
    sd.Delivered_Orders,
    sat.Reviewed_Orders

FROM seller_sales ss
JOIN seller_delivery sd
    ON ss.seller_id = sd.seller_id
JOIN seller_satisfaction sat
    ON ss.seller_id = sat.seller_id
JOIN sellers s
    ON ss.seller_id = s.seller_id

WHERE sd.Delivered_Orders >= 100
  AND sat.Reviewed_Orders >= 100

ORDER BY ss.Total_Item_Revenue DESC
LIMIT 15;


