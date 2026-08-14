USE olist_ecommerce;

CREATE TABLE monthly_gmv AS
SELECT
    order_month,
    ROUND(SUM(item_revenue), 2) AS total_gmv,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(SUM(item_revenue)) OVER (
        ORDER BY order_month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) AS moving_avg_3m
FROM clean_orders
GROUP BY order_month
ORDER BY order_month;