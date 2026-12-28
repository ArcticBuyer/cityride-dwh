{{ config(materialized='ephemeral') }}

select
    ride_id,
    client_id,
    station_code,
    ride_date,
    amount
from {{ ref('stg_rides') }}
where status = 'completed'