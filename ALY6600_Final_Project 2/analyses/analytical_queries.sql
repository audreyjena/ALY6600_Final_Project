-- Query 1: Which menu items generate the highest total sales within each item category?
with item_sales as (
    select
        mi.item_category,
        mi.item_name,
        sum(f.line_total) as total_sales
    from {{ ref('fct_order_line') }} f
    join {{ ref('dim_menu_item') }} mi
      on f.menu_item_key = mi.menu_item_key
    group by mi.item_category, mi.item_name
)
select
    item_category,
    item_name,
    total_sales,
    dense_rank() over (
        partition by item_category
        order by total_sales desc
    ) as category_sales_rank
from item_sales
qualify category_sales_rank <= 5
order by item_category, category_sales_rank;


-- Query 2: What is the cumulative daily sales total over time?
with daily_sales as (
    select
        dt.full_date,
        sum(f.line_total) as daily_sales
    from {{ ref('fct_order_line') }} f
    join {{ ref('dim_date') }} dt
      on f.date_key = dt.date_key
    group by dt.full_date
)
select
    full_date,
    daily_sales,
    sum(daily_sales) over (
        order by full_date
        rows between unbounded preceding and current row
    ) as cumulative_sales
from daily_sales
order by full_date;


-- Query 3: How did daily sales change compared with the previous calendar day with recorded orders?
with daily_sales as (
    select
        dt.full_date,
        sum(f.line_total) as daily_sales
    from {{ ref('fct_order_line') }} f
    join {{ ref('dim_date') }} dt
      on f.date_key = dt.date_key
    group by dt.full_date
)
select
    full_date,
    daily_sales,
    lag(daily_sales) over (order by full_date) as previous_recorded_day_sales,
    daily_sales - lag(daily_sales) over (order by full_date) as sales_change
from daily_sales
order by full_date;
