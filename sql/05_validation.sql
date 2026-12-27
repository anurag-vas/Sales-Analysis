-- Row counts: compare each with the number of records in its CSV.
SELECT 'orders' AS t, COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews;

-- The fact table must not multiply rows: these two results should match.
SELECT COUNT(*) AS rows, SUM(price) AS revenue FROM order_items;
SELECT COUNT(*) AS rows, SUM(price) AS revenue FROM bi_fact_sales;

-- Should return no rows.
SELECT order_id, order_item_id, COUNT(*)
FROM bi_fact_sales
GROUP BY 1, 2
HAVING COUNT(*) > 1;
