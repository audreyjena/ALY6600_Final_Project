-- Grain: one row per order_id + item_id combination.
-- The source contains 23 repeated order/item pairs. Consolidating them preserves
-- the Milestone 3 declared grain while adding their quantities, line totals,
-- and line-level discounts. Unit price is stable within each pair.
-- Tip is an order-level amount repeated on each item row; MAX retains its value
-- but it must not be summed from this line-grain fact table.

with source_lines as (
    select *
    from {{ ref('stg_fp_orders') }}
),

consolidated as (
    select
        order_id,
        item_id,
        min(order_datetime) as order_datetime,
        min(customer_id) as customer_id,
        min(restaurant_id) as restaurant_id,
        min(driver_id) as driver_id,
        max(item_category) as item_category,
        max(unit_price) as unit_price,
        sum(quantity) as quantity,
        sum(line_total) as line_total,
        sum(coalesce(discount, 0)) as discount,
        max(tip) as tip,
        max(payment_method) as payment_method,
        max(order_status) as order_status
    from source_lines
    group by order_id, item_id
)

select
    md5(concat(order_id::varchar, '-', item_id::varchar)) as order_line_key,
    order_id,
    item_id,
    order_datetime,
    customer_id,
    restaurant_id,
    driver_id,
    item_category,
    unit_price,
    quantity,
    line_total,
    discount,
    tip,
    payment_method,
    order_status
from consolidated
