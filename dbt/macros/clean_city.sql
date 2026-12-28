{% macro clean_city(column) %}

    case
        when lower(trim({{ column }})) in
            ('spb', 'спб', 'санкт-петербург')
            then 'Санкт-Петербург'
        when lower(trim({{ column }})) in
            ('kazan', 'казань')
            then 'Казань'
        else {{ clean_text(column) }}
    end

{% endmacro %}