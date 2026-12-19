with customer_versions as (
    select
        customer_id,
        first_name,
        last_name,
        email,
        phone,
        zip,
        city,
        state,
        loyalty_tier,
        signup_date,
        dbt_valid_from,
        dbt_valid_to,
        row_number() over (
            partition by customer_id
            order by dbt_valid_from
        ) as version_number
    from {{ ref('snap_customer_history') }}
)

select
    md5(concat(customer_id::varchar, '|', coalesce(dbt_valid_from::varchar, '1900-01-01'))) as customer_key,
    customer_id,
    first_name,
    last_name,
    concat(first_name, ' ', last_name) as customer_name,
    email,
    phone,
    zip,
    city,
    state,
    loyalty_tier,
    signup_date,
    case when version_number = 1 then '1900-01-01'::timestamp_ntz else dbt_valid_from end as effective_start_at,
    dbt_valid_to as effective_end_at,
    (dbt_valid_to is null) as is_current
from customer_versions
