select
    restaurant_id::number as restaurant_id,
    trim(restaurant_name) as restaurant_name,
    initcap(trim(cuisine)) as cuisine,
    zip::varchar as zip,
    initcap(trim(city)) as city,
    upper(trim(state)) as state,
    commission_rate::number(5,4) as commission_rate,
    is_active::boolean as is_active
from {{ source('food_delivery', 'FP_RESTAURANTS') }}
