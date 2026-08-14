USE olist_ecommerce;

CREATE TABLE seller_performance AS
WITH seller_stats AS (
    SELECT
        oe.seller_id,
        COUNT(*) AS total_orders,
        ROUND(AVG(oe.delivery_delay_days), 1) AS avg_delay_days,
        ROUND(AVG(oe.review_score), 2) AS avg_review_score
    FROM order_experience oe
    GROUP BY oe.seller_id
    HAVING COUNT(*) >= 10  
)
SELECT
    seller_id,
    total_orders,
    avg_delay_days,
    avg_review_score
FROM seller_stats
ORDER BY avg_review_score ASC, avg_delay_days DESC;