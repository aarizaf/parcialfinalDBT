{{ config(materialized='table') }}

SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    c.country_code,
    o.amount,
    o.currency,
    o.amount_usd,
    o.order_status,
    o.order_year,
    CASE
        WHEN o.amount_usd > 200 THEN 'High Value'
        WHEN o.amount_usd > 100 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_value_segment
FROM {{ ref('stg_orders') }} o
LEFT JOIN {{ ref('stg_customers') }} c
    ON o.customer_id = c.customer_id