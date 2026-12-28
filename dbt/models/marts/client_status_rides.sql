select
    c.client_id,
    c.full_name,
    {% for s in ride_statuses() %}
        count(r.ride_id) filter (where r.status = '{{ s }}') as {{ s }}_rides{% if not loop.last %},{% endif %}
    {% endfor %}
from {{ ref('dim_clients') }} c
left join {{ ref('stg_rides') }} r
    on c.client_id = r.client_id
group by c.client_id, c.full_name