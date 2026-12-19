{% snapshot snap_customer_history %}

{{
    config(
      target_schema=env_var('DBT_TARGET_SCHEMA', 'ANALYTICS'),
      unique_key='customer_id',
      strategy='check',
      check_cols=['first_name', 'last_name', 'email', 'phone', 'zip', 'city', 'state', 'loyalty_tier']
    )
}}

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
    signup_date
from {{ ref('stg_fp_customers') }}

{% endsnapshot %}
