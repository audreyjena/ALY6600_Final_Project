-- The declared fact grain is one row per order and menu item.
-- Any returned row indicates that the grain has been duplicated.
select order_id_dd, menu_item_key, count(*) as row_count
from {{ ref('fct_order_line') }}
group by order_id_dd, menu_item_key
having count(*) > 1
