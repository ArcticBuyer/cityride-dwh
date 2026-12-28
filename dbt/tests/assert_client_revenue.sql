select *
from {{ ref('mart_client_revenue') }}
where (completed_rides = 0 and revenue <> 0)
   or (completed_rides > 0 and revenue <= 0)