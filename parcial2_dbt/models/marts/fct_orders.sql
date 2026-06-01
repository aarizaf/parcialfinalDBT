{{ config(materialized='table') }}

SELECT
    order_id,
    customer_id,
    customer_name,
    country_code,
    amount,
    currency,
    amount_usd,
    order_status,
    order_year,
    order_value_segment
FROM {{ ref('int_customer_orders') }}