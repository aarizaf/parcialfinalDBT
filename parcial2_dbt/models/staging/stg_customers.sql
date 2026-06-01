{{ config(materialized='view') }}

SELECT
    customer_id,
    {{ clean_string('customer_name') }} as customer_name,
    country_code,
    registration_year
FROM {{ ref('raw_customers') }}
WHERE registration_year >= {{ var("year_filter") }}