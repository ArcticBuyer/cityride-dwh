{% macro ride_statuses() %}
    {% set statuses = ['completed', 'cancelled', 'in_progress'] %}
    {{ return(statuses) }}
{% endmacro %}