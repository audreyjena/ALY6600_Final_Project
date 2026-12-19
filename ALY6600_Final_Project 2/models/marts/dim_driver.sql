select
    md5(driver_id::varchar) as driver_key,
    driver_id,
    driver_name,
    vehicle_type,
    region,
    hire_date,
    driver_status
from {{ ref('stg_fp_drivers') }}
