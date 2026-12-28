{{ config(
    materialized='incremental',
    unique_key='ride_date'
) }}

select
    ride_date,
    count(*) as rides_count,
    count(*) filter (where status = 'completed') as completed_rides,
    count(*) filter (where status = 'cancelled') as cancelled_rides,
    count(*) filter (where status = 'in_progress') as in_progress_rides,
    coalesce(sum(amount) filter (where status = 'completed'), 0) as revenue
from {{ ref('stg_rides') }}
{% if is_incremental() %}
where ride_date >= (select max(ride_date) from {{ this }})
{% endif %}
group by ride_date