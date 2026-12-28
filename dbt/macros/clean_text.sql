{% macro clean_text(column) %}
    initcap(trim({{ column  }}))
{% endmacro %}