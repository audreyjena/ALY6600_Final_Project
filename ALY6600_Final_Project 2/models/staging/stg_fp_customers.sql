select
    customer_id::number as customer_id,
    trim(first_name) as first_name,
    trim(last_name) as last_name,
    nullif(trim(email), '') as email,
    nullif(trim(phone), '') as phone,
    zip::varchar as zip,
    initcap(trim(city)) as city,
    upper(trim(state)) as state,
    initcap(trim(loyalty_tier)) as loyalty_tier,
    signup_date::date as signup_date
from {{ source('food_delivery', 'FP_CUSTOMERS') }}
