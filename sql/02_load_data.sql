-- Run with psql from the folder that holds the Olist CSV files.
\copy customers            FROM 'olist_customers_dataset.csv'           CSV HEADER
\copy sellers              FROM 'olist_sellers_dataset.csv'             CSV HEADER
\copy category_translation FROM 'product_category_name_translation.csv' CSV HEADER
\copy products             FROM 'olist_products_dataset.csv'            CSV HEADER
\copy orders               FROM 'olist_orders_dataset.csv'              CSV HEADER
\copy order_items          FROM 'olist_order_items_dataset.csv'         CSV HEADER
\copy order_payments       FROM 'olist_order_payments_dataset.csv'      CSV HEADER
\copy order_reviews        FROM 'olist_order_reviews_dataset.csv'       CSV HEADER
