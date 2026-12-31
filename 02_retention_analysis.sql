-- Delivered orders only. A repeat purchase must occur on a later calendar day.
WITH ranked AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY customer_unique_id ORDER BY purchased_at, order_id
    ) AS purchase_rank
    FROM vw_orders
    WHERE order_status = 'delivered'
), first_orders AS (
    SELECT * FROM ranked WHERE purchase_rank = 1
), customers AS (
    SELECT f.customer_unique_id, f.is_late,
           EXISTS (
               SELECT 1 FROM ranked r
               WHERE r.customer_unique_id = f.customer_unique_id
                 AND r.purchased_at::date > f.purchased_at::date
           ) AS returned
    FROM first_orders f
)
SELECT COUNT(*) AS customers, COUNT(*) FILTER (WHERE returned) AS returning_customers,
       ROUND(100.0 * COUNT(*) FILTER (WHERE returned) / NULLIF(COUNT(*), 0), 2) AS retention_pct
FROM customers;

SELECT o.is_late, COUNT(r.review_score) AS reviewed_orders,
       ROUND(AVG(r.review_score), 2) AS avg_review_score
FROM vw_orders o
LEFT JOIN vw_order_reviews r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered' AND o.is_late IS NOT NULL
GROUP BY o.is_late
ORDER BY o.is_late;
