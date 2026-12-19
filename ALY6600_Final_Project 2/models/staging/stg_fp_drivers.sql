select
    driver_id::number as driver_id,
    trim(driver_name) as driver_name,
    initcap(trim(vehicle_type)) as vehicle_type,
    initcap(trim(region)) as region,
    hire_date::date as hire_date,
    initcap(trim(status)) as driver_status
from {{ source('food_delivery', 'FP_DRIVERS') }}
