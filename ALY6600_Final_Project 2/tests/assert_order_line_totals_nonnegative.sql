-- Negative quantity, price, or line revenue would distort sales and units-sold KPIs.
select *
from {{ ref('fct_order_line') }}
where quantity < 0
   or unit_price < 0
   or line_total < 0
   or discount < 0
