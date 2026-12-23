{% macro tag (column, node)%}
    CASE
        WHEN {{column}} > 200 THEN 'VERY HIGH'
        WHEN {{column}} > 100 THEN 'HIGH'
        ELSE 'LOW'
    END
{% endmacro %}