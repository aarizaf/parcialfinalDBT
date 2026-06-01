{{ config(materialized='view') }}

SELECT
    order_id,
    customer_id,
    amount,
    currency,
    order_status,
    order_year,
    {{ convert_to_usd('amount', 'currency') }} as amount_usd
FROM {{ ref('raw_orders') }}
WHERE order_year >= {{ var("year_filter") }}