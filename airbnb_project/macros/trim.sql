{% macro trim(column) %}
    TRIM({{ column }})
{% endmacro %}