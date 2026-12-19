with order_dates as (
    select distinct to_date(order_datetime) as full_date
    from {{ ref('stg_fp_orders') }}
)

select
    to_number(to_char(full_date, 'YYYYMMDD')) as date_key,
    full_date,
    day(full_date) as day_of_month,
    dayofweekiso(full_date) as day_of_week_number,
    dayname(full_date) as day_name,
    month(full_date) as month_number,
    monthname(full_date) as month_name,
    quarter(full_date) as quarter_number,
    year(full_date) as year_number,
    weekofyear(full_date) as week_of_year
from order_dates
