-- tests/assert_paid_orders_have_amount.sql
-- Regla de negocio: Una orden pagada (paid) DEBE tener un monto > 0.

SELECT 
    order_id,
    customer_id,
    amount,
    order_status
FROM {{ ref('stg_orders') }}
WHERE order_status = 'paid'
  AND amount <= 0