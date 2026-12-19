-- The fact grain is one row per distinct order/item pair. If the counts differ,
-- an intermediate aggregation or dimension join has dropped or multiplied rows.
with expected as (
    select count(*) as expected_count
    from (
        select order_id, item_id
        from {{ ref('stg_fp_orders') }}
        group by order_id, item_id
    ) pairs
),
actual as (
    select count(*) as actual_count
    from {{ ref('fct_order_line') }}
)
select *
from expected cross join actual
where expected_count <> actual_count
