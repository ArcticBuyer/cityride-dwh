select
    client_id,
    {{ clean_text('full_name') }} as full_name,
    {{ clean_city('city') }} as city,
    {{ to_bool('is_active') }} as is_active,
    cast(registered_at as timestamp) as registered_at,
    updated_at
from {{ source('raw', 'clients') }}
where client_id is not null