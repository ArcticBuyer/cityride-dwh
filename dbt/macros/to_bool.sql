{% macro to_bool(column) %}
    case when lower(trim({{ column }})) in ('true', '1', 'yes', 'y') then true
         else false end
{% endmacro %}