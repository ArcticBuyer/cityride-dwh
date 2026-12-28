select
    ride_id,
    client_id,
    upper(trim(station_code)) as station_code,
    cast(trim(ride_date) as date) as ride_date,
    case 
        when {{ clean_status('status') }} in ('canceled', 'cancelled') then 'cancelled'
        else {{ clean_status('status') }}
    end as status,
    amount,
    updated_at
from {{ source('raw', 'rides') }}
where ride_id is not null