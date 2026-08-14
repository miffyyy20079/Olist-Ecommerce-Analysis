USE olist_ecommerce;

CREATE TABLE order_experience AS
SELECT
    co.order_id,
    co.seller_id,
    co.delivery_delay_days,
    r.review_score
FROM clean_orders co
JOIN olist_order_reviews_dataset r ON co.order_id = r.order_id
WHERE co.delivery_delay_days IS NOT NULL;