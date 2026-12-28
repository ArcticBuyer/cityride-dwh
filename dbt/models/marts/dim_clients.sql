select
    client_id,
    coalesce(nullif(full_name, ''), 'Unknown') as full_name,
    coalesce(nullif(city, ''), 'Unknown') as city,
    is_active,
    registered_at,
    updated_at
from {{ ref('stg_clients') }}