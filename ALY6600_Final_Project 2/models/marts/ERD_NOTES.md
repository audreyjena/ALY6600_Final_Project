# Star schema relationship notes

Central fact: `FCT_ORDER_LINE`
- Grain: one row per distinct `(order_id, item_id)` combination.
- Degenerate dimension: `ORDER_ID_DD`.
- Foreign keys: `CUSTOMER_KEY`, `RESTAURANT_KEY`, `MENU_ITEM_KEY`, `DRIVER_KEY`, `DATE_KEY`.
- Measures: `QUANTITY`, `UNIT_PRICE`, `LINE_TOTAL`, `DISCOUNT`, `TIP`.
- `PAYMENT_METHOD` and `ORDER_STATUS` are retained as low-cardinality transaction descriptors on the fact, not separate dimensions.

Dimensions:
- `DIM_CUSTOMER` (Type 2 snapshot): customer identifier, first/last name, email, phone, ZIP, city, state, loyalty tier, signup date, effective dates, current flag.
- `DIM_RESTAURANT`: restaurant identifier, name, cuisine, ZIP, city, state, commission rate, active flag.
- `DIM_MENU_ITEM`: item identifier, restaurant identifier, item name, category, base price.
- `DIM_DRIVER`: driver identifier, name, vehicle type, region, hire date, status.
- `DIM_DATE`: date key, full date, day, day-of-week, month, quarter, year, week.

Each dimension has a one-to-many relationship to the fact table. The menu-item dimension retains the restaurant natural identifier as a descriptive attribute, but it is not snowflaked into a second dimension relationship; the fact separately references restaurant for direct restaurant-level analysis.

The raw order source has 5,011 rows and 23 repeated `(order_id, item_id)` pairs. The intermediate model consolidates those repeated pairs to match the declared order-item grain, resulting in 4,988 fact rows. The source tip is order-level and repeated on each item row, so it must not be summed from this fact table.
