
-- Olist E-commerce: Payment Approval Data Quality
-- Investigation of missing payment approval dates
-- 1. Count missing approval dates by order status
SELECT
    order_status,
    COUNT(order_id) AS missing_approval_orders
FROM olist_orders_dataset
WHERE order_approved_at = ''
GROUP BY order_status
ORDER BY missing_approval_orders DESC;
-- 2. Investigate delivered orders without approval dates
-- Check associated payment records
SELECT
    olist_orders_dataset.order_id,
    olist_orders_dataset.order_status,
    olist_orders_dataset.order_purchase_timestamp,
    olist_orders_dataset.order_approved_at,
    olist_orders_dataset.order_delivered_customer_date,
    olist_order_payments_dataset.payment_sequential,
    olist_order_payments_dataset.payment_type,
    olist_order_payments_dataset.payment_value
FROM olist_orders_dataset
LEFT JOIN olist_order_payments_dataset
    ON olist_orders_dataset.order_id =
       olist_order_payments_dataset.order_id
WHERE olist_orders_dataset.order_status = 'delivered'
  AND olist_orders_dataset.order_approved_at = ''
ORDER BY olist_orders_dataset.order_purchase_timestamp ASC;
-- 3. Check the observation period of the dataset
SELECT
    MIN(order_purchase_timestamp) AS first_order_date,
    MAX(order_purchase_timestamp) AS last_order_date
FROM olist_orders_dataset;
-- 4. Compare with all delivered boleto orders
-- January-February 2017
SELECT
    olist_orders_dataset.order_id,
    olist_orders_dataset.order_purchase_timestamp,
    olist_orders_dataset.order_approved_at,
    olist_orders_dataset.order_status,
    olist_order_payments_dataset.payment_sequential,
    olist_order_payments_dataset.payment_type,
    olist_order_payments_dataset.payment_value
FROM olist_orders_dataset
JOIN olist_order_payments_dataset
    ON olist_orders_dataset.order_id =
       olist_order_payments_dataset.order_id
WHERE olist_orders_dataset.order_status = 'delivered'
  AND olist_order_payments_dataset.payment_type = 'boleto'
  AND olist_orders_dataset.order_purchase_timestamp >= '2017-01-01'
  AND olist_orders_dataset.order_purchase_timestamp < '2017-03-01'
ORDER BY olist_orders_dataset.order_approved_at ASC,
         olist_orders_dataset.order_purchase_timestamp ASC;
-- 5. Calculate the missing approval rate
-- Count distinct orders to avoid duplicates after JOIN
SELECT
    COUNT(DISTINCT olist_orders_dataset.order_id)
        AS total_delivered_boleto_orders,
    COUNT(DISTINCT CASE
        WHEN olist_orders_dataset.order_approved_at = ''
        THEN olist_orders_dataset.order_id
    END) AS missing_approval_orders,
    ROUND(
        100.0 *
        COUNT(DISTINCT CASE
            WHEN olist_orders_dataset.order_approved_at = ''
            THEN olist_orders_dataset.order_id
        END)
        /
        NULLIF(
            COUNT(DISTINCT olist_orders_dataset.order_id),
            0
        ),
        2
    ) AS missing_approval_rate_pct
FROM olist_orders_dataset
JOIN olist_order_payments_dataset
    ON olist_orders_dataset.order_id =
       olist_order_payments_dataset.order_id
WHERE olist_orders_dataset.order_status = 'delivered'
  AND olist_order_payments_dataset.payment_type = 'boleto'
  AND olist_orders_dataset.order_purchase_timestamp >= '2017-01-01'
  AND olist_orders_dataset.order_purchase_timestamp < '2017-03-01';
