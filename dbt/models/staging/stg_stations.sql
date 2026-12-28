select 
    upper(trim(station_code)) as station_code,
    {{ clean_text('station_name') }} as station_name,
    {{ clean_city('city') }} as city,
    {{ to_bool('is_active') }} as is_active
from {{ source('raw', 'stations') }}
where station_code is not null