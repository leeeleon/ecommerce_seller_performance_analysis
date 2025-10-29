CREATE TABLE dim_customer (
    customer_id VARCHAR PRIMARY KEY,
    customer_unique_id VARCHAR,
    customer_zip_code_prefix INT,
    customer_city TEXT,
    customer_state TEXT
);

CREATE TABLE dim_seller (
    seller_id VARCHAR PRIMARY KEY,
    seller_zip_code_prefix INT,
    seller_city TEXT,
    seller_state TEXT
);

CREATE TABLE dim_product (
    product_id VARCHAR PRIMARY KEY,
    product_category_name TEXT,
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

CREATE TABLE fact_orders (
    order_id VARCHAR PRIMARY KEY,
    customer_id VARCHAR,
    order_status TEXT,
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id)
);

CREATE TABLE fact_order_items (
    order_id VARCHAR,
    order_item_id INT,
    product_id VARCHAR,
    seller_id VARCHAR,
    shipping_limit_date TIMESTAMP,
    price NUMERIC(10,2),
    freight_value NUMERIC(10,2),
    PRIMARY KEY (order_id, order_item_id),
    FOREIGN KEY (order_id) REFERENCES fact_orders(order_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (seller_id) REFERENCES dim_seller(seller_id)
);

CREATE TABLE fact_order_payments (
    order_id VARCHAR,
    payment_sequential INT,
    payment_type TEXT,
    payment_installments INT,
    payment_value NUMERIC(10,2),
    PRIMARY KEY (order_id, payment_sequential),
    FOREIGN KEY (order_id) REFERENCES fact_orders(order_id)
);

CREATE TABLE fact_order_reviews (
    review_id VARCHAR PRIMARY KEY,
    order_id VARCHAR,
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES fact_orders(order_id)
);

CREATE TABLE dim_geolocation (
    geolocation_zip_code_prefix INT,
    geolocation_lat NUMERIC(9,6),
    geolocation_lng NUMERIC(9,6),
    geolocation_city TEXT,
    geolocation_state TEXT
);

CREATE TABLE dim_product_category_translation (
    product_category_name TEXT PRIMARY KEY,
    product_category_name_english TEXT
);

\copy dim_customer FROM 'data/raw/olist_customers_dataset.csv' DELIMITER ',' CSV HEADER;
\copy dim_seller FROM 'data/raw/olist_sellers_dataset.csv' DELIMITER ',' CSV HEADER;
\copy dim_product FROM 'data/raw/olist_products_dataset.csv' DELIMITER ',' CSV HEADER;
\copy fact_orders FROM 'data/raw/olist_orders_dataset.csv' DELIMITER ',' CSV HEADER;
\copy fact_order_items FROM 'data/raw/olist_order_items_dataset.csv' DELIMITER ',' CSV HEADER;
\copy fact_order_payments FROM 'data/raw/olist_order_payments_dataset.csv' DELIMITER ',' CSV HEADER;
\copy fact_order_reviews FROM 'data/raw/olist_order_reviews_dataset.csv' DELIMITER ',' CSV HEADER;
\copy dim_geolocation FROM 'data/raw/olist_geolocation_dataset.csv' DELIMITER ',' CSV HEADER;
\copy dim_product_category_translation FROM 'data/raw/product_category_name_translation.csv' DELIMITER ',' CSV HEADER;