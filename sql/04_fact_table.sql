-- One row per order item. Payments and reviews are reduced to one row
-- per order BEFORE joining, so item rows are never multiplied.
DROP TABLE IF EXISTS bi_fact_sales;

CREATE TABLE bi_fact_sales AS
WITH pay AS (
    SELECT order_id,
           (ARRAY_AGG(payment_type ORDER BY payment_value DESC))[1] AS payment_type,
           MAX(payment_installments) AS payment_installments,
           SUM(payment_value)        AS payment_value
    FROM order_payments
    GROUP BY order_id
),
rev AS (   -- latest review per order
    SELECT DISTINCT ON (order_id) order_id, review_score
    FROM order_reviews
    ORDER BY order_id, review_answer_timestamp DESC
)
SELECT
    i.order_id, i.order_item_id, i.product_id, i.seller_id, i.shipping_limit_date,
    i.price, i.freight_value,
    o.customer_id, c.customer_unique_id, o.order_status,
    o.order_purchase_timestamp::date                     AS purchase_date,
    DATE_TRUNC('month', o.order_purchase_timestamp)::date AS purchase_month,
    o.order_delivered_customer_date::date                AS delivered_date,
    o.order_estimated_delivery_date::date                AS estimated_date,
    o.order_delivered_customer_date::date
      - o.order_purchase_timestamp::date                 AS delivery_days,
    CASE WHEN o.order_delivered_customer_date::date
            > o.order_estimated_delivery_date::date THEN 1 ELSE 0 END AS is_late,
    c.customer_city, c.customer_state,
    COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category,
    r.review_score,
    pay.payment_type,
    pay.payment_installments,
    -- order total kept on the first item only, so SUM() stays correct
    CASE WHEN i.order_item_id = 1 THEN pay.payment_value END AS payment_value,
    s.seller_city, s.seller_state
FROM order_items i
JOIN orders o     ON o.order_id = i.order_id
JOIN customers c  ON c.customer_id = o.customer_id
JOIN products p   ON p.product_id = i.product_id
JOIN sellers s    ON s.seller_id = i.seller_id
LEFT JOIN category_translation t ON t.product_category_name = p.product_category_name
LEFT JOIN pay   ON pay.order_id = i.order_id
LEFT JOIN rev r ON r.order_id = i.order_id;

ALTER TABLE bi_fact_sales ADD PRIMARY KEY (order_id, order_item_id);
CREATE INDEX idx_fact_date     ON bi_fact_sales (purchase_date);
CREATE INDEX idx_fact_category ON bi_fact_sales (category);
CREATE INDEX idx_fact_cstate   ON bi_fact_sales (customer_state);
CREATE INDEX idx_fact_seller   ON bi_fact_sales (seller_id);
ANALYZE bi_fact_sales;
