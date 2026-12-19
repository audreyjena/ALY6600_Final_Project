with lines as (
    select * from {{ ref('int_order_lines') }}
),

customer_matches as (
    select
        l.order_line_key,
        c.customer_key
    from lines l
    left join {{ ref('dim_customer') }} c
      on l.customer_id = c.customer_id
     and l.order_datetime >= coalesce(c.effective_start_at, '1900-01-01'::timestamp_ntz)
     and l.order_datetime < coalesce(c.effective_end_at, '9999-12-31'::timestamp_ntz)
)

select
    l.order_line_key,
    l.order_id as order_id_dd,
    cm.customer_key,
    r.restaurant_key,
    mi.menu_item_key,
    d.driver_key,
    dt.date_key,
    l.order_datetime,
    l.order_line_number,
    l.quantity,
    l.unit_price,
    l.line_total,
    l.discount,
    l.tip,
    l.payment_method,
    l.order_status
from lines l
left join customer_matches cm
  on l.order_line_key = cm.order_line_key
left join {{ ref('dim_restaurant') }} r
  on l.restaurant_id = r.restaurant_id
left join {{ ref('dim_menu_item') }} mi
  on l.item_id = mi.item_id
left join {{ ref('dim_driver') }} d
  on l.driver_id = d.driver_id
left join {{ ref('dim_date') }} dt
  on to_date(l.order_datetime) = dt.full_date
