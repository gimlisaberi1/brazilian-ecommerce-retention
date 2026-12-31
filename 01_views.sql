-- Import the Olist CSVs into PostgreSQL tables with their CSV column names.
-- Table names below match the CSV filenames without the extension.
CREATE OR REPLACE VIEW vw_orders AS
SELECT o.order_id, o.customer_id, c.customer_unique_id,
       c.customer_city, c.customer_state, o.order_status,
       o.order_purchase_timestamp::timestamp AS purchased_at,
       o.order_delivered_customer_date::timestamp AS delivered_at,
       o.order_estimated_delivery_date::timestamp AS estimated_delivery_at,
       CASE WHEN o.order_delivered_customer_date IS NULL
                  OR o.order_estimated_delivery_date IS NULL THEN NULL
            ELSE o.order_delivered_customer_date::date > o.order_estimated_delivery_date::date
       END AS is_late
FROM olist_orders_dataset o
JOIN olist_customers_dataset c ON c.customer_id = o.customer_id;

CREATE OR REPLACE VIEW vw_order_items AS
SELECT i.order_id, i.order_item_id, i.product_id, i.seller_id,
       i.price, i.freight_value, p.product_category_name,
       COALESCE(t.product_category_name_english, p.product_category_name) AS category
FROM olist_order_items_dataset i
LEFT JOIN olist_products_dataset p ON p.product_id = i.product_id
LEFT JOIN product_category_name_translation t
  ON t.product_category_name = p.product_category_name;

CREATE OR REPLACE VIEW vw_order_reviews AS
SELECT order_id, AVG(review_score::numeric) AS review_score
FROM olist_order_reviews_dataset
GROUP BY order_id;
