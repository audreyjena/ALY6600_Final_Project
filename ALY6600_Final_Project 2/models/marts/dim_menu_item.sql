select
    md5(item_id::varchar) as menu_item_key,
    item_id,
    restaurant_id,
    item_name,
    item_category,
    base_price
from {{ ref('stg_fp_menu_items') }}
