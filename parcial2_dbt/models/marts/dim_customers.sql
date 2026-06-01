{{ config(materialized='table') }}

SELECT DISTINCT
    customer_id,
    customer_name,
    country_code,
    registration_year
FROM {{ ref('stg_customers') }}