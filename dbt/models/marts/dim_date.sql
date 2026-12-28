select distinct
    to_char(ride_date, 'YYYYMMDD')::int as date_key,
    ride_date as full_date,
    extract(year from ride_date)::int as year,
    extract(month from ride_date)::int as month
from {{ ref('stg_rides') }}
order by full_date