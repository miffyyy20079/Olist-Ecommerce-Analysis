USE olist_ecommerce;

CREATE TABLE customer_tier AS
WITH customer_rfm AS (
    SELECT
        customer_unique_id,
        MAX(order_purchase_timestamp) AS last_purchase_date,
        DATEDIFF((SELECT MAX(order_purchase_timestamp) FROM clean_orders),
             MAX(order_purchase_timestamp)) AS recency_days,
        COUNT(DISTINCT order_id) AS frequency,
        ROUND(SUM(item_revenue), 2) AS monetary
    FROM clean_orders
    GROUP BY customer_unique_id
),
ranked_customer AS (
    SELECT *,
        NTILE(5) OVER (ORDER BY monetary DESC) AS revenue_rank_group
    FROM customer_rfm
)
SELECT
    customer_unique_id,
    frequency,
    monetary,
    recency_days,
    revenue_rank_group,
    CASE
        WHEN revenue_rank_group = 1 THEN 'VIP (Top 20%)'
        WHEN revenue_rank_group <= 3 THEN 'Regular'
        ELSE 'Low-value'
    END AS customer_tier
FROM ranked_customer;