{% macro convert_to_usd(amount, currency) %}
    case
        when {{ currency }} = 'USD' then {{ amount }}
        when {{ currency }} = 'COP' then {{ amount }} / 4000
        else {{ amount }}
    end
{% endmacro %}