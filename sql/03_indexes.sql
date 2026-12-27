-- Indexes on join columns to speed up building the fact table.
CREATE INDEX idx_orders_customer   ON orders (customer_id);
CREATE INDEX idx_items_product     ON order_items (product_id);
CREATE INDEX idx_items_seller      ON order_items (seller_id);
CREATE INDEX idx_reviews_order     ON order_reviews (order_id);
-- order_items and order_payments are already indexed on order_id by their primary keys.
