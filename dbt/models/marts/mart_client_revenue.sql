select
    c.client_id,
    c.full_name,
    c.city,
    c.is_active,
    count(r.ride_id) as completed_rides,
    coalesce(sum(r.amount), 0) as revenue
from {{ ref('dim_clients') }} c
left join {{ ref('int_completed_rides') }} r
    on c.client_id = r.client_id
group by c.client_id, c.full_name, c.city, c.is_active