USE olist_ecommerce;

CREATE TABLE review_delay_summary AS
SELECT
    r.review_score,
    COUNT(*) AS order_count,
    ROUND(AVG(co.delivery_delay_days), 1) AS avg_delay
FROM clean_orders co
JOIN olist_order_reviews_dataset r ON co.order_id = r.order_id
GROUP BY r.review_score
ORDER BY r.review_score;