with taxi_zone_lookup as (
    SELECT 
    *
    FROM 
    {{ ref('taxi_zone_lookup') }}
),

renamed as (
    SELECT 
    locationid as location_id,
    borough,
    zone,
    service_zone
    FROM 
    taxi_zone_lookup
)

select * 
from renamed