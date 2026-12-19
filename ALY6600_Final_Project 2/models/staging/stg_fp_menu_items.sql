select
    item_id::number as item_id,
    restaurant_id::number as restaurant_id,
    trim(item_name) as item_name,
    initcap(trim(item_category)) as item_category,
    base_price::number(10,2) as base_price
from {{ source('food_delivery', 'FP_MENU_ITEMS') }}
