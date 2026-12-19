select
    md5(restaurant_id::varchar) as restaurant_key,
    restaurant_id,
    restaurant_name,
    cuisine,
    zip,
    city,
    state,
    commission_rate,
    is_active
from {{ ref('stg_fp_restaurants') }}
