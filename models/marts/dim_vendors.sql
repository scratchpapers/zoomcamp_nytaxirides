WITH trips_unioned as ( 
    SELECT * FROM {{ ref('int_trips_unioned') }}
),

vendors as ( 
    SELECT 
    distinct vendor_id,
    {{ get_vendor_names('vendor_id') }} as vendor_name
    FROM trips_unioned
)

SELECT * 
FROM vendors