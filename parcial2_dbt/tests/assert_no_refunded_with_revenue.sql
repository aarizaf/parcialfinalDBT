-- tests/assert_no_refunded_with_revenue.sql
-- Regla de negocio: Las órdenes reembolsadas (refunded) NO deben tener monto positivo.

SELECT
    order_id,
    customer_id,
    amount,
    order_status
FROM {{ ref('stg_orders') }}
WHERE order_status = 'refunded'
  AND amount > 0
