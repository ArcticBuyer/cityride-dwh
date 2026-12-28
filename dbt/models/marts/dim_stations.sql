select
    station_code,
    station_name,
    city,
    is_active
from {{ ref('stg_stations') }}