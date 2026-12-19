# ALY6600 Final Project — Food Delivery Analytics (dbt + Snowflake)

This project transforms the five food-delivery source tables into a tested dimensional star schema for Tableau. It is based on the Milestone 1–3 food-delivery dataset and declared order-line grain.

## 1. Source tables required in Snowflake

Load these five CSVs from `source_data/` into a Snowflake schema (default `PUBLIC`) using the exact table names:

- `FP_CUSTOMERS`
- `FP_DRIVERS`
- `FP_MENU_ITEMS`
- `FP_RESTAURANTS`
- `FP_ORDERS`

The source data is included in this local ZIP for loading convenience. **Do not commit `source_data/` to a public GitHub repository** because the customer/order files contain contact fields. `.gitignore` excludes the folder.

## 2. Project structure

```text
models/
  staging/       one cleaned model per source table; source() references
  intermediate/  order/item grain consolidation
  marts/         five dimensions and one fact table
snapshots/       customer SCD Type 2 snapshot
 tests/          YAML generic tests and custom SQL tests
analyses/        three analytical window-function queries
setup/          source-table DDL and connection/run notes
```

Staging and intermediate models are views. Mart dimensions and facts are tables.

## 3. Dimensional model and grain

`fct_order_line` has one row per distinct `(order_id, item_id)` combination. `order_id_dd` is the degenerate order identifier. It joins to `dim_customer`, `dim_restaurant`, `dim_menu_item`, `dim_driver`, and `dim_date` through surrogate keys.

The raw order file has 5,011 rows and 2,600 distinct orders. It contains 23 repeated order/item combinations. `int_order_lines` consolidates those repeated combinations to preserve the declared order-item grain, producing 4,988 fact rows. Quantity, line total, and line-level discount are summed. Unit price is retained because it is consistent within each order/item pair.

### Measure handling

- `quantity`: additive.
- `line_total`: additive; use `SUM(line_total)` for order-line revenue.
- `discount`: additive monetary amount after missing values are treated as zero. This is an assumption; confirm whether blank means no discount.
- `unit_price`: non-additive; do not sum it.
- `tip`: the source repeats an order-level tip on each item row. It remains available for reference, but **do not sum it from the line-grain fact**. To report tips, first select one tip per `order_id` (for example `MAX(tip)` grouped by order), then sum the order-level results.

The supplied customer source is a current-state extract. The Type 2 snapshot records changes observed after the first snapshot run; it cannot reconstruct historical customer values that were never supplied.

## 4. Snowflake setup

1. In Snowsight, upload each CSV from `source_data/` into your chosen database/schema, using the matching table name above. Use the header row as column names. The source table columns are listed in `setup/create_source_tables.sql`.
2. Copy `profiles.yml.example` to `~/.dbt/profiles.yml` and replace the placeholders with your own Snowflake account, user, password, role, warehouse, and database. Never commit the real profile.
3. Set `DBT_SOURCE_SCHEMA` if the five source tables are not in `PUBLIC`. Set `DBT_TARGET_SCHEMA` if you want a target schema other than `ANALYTICS`.
4. Install dbt and the Snowflake adapter: `python -m pip install dbt-snowflake`.
5. From this project folder, run the commands in the order below.

```bash
dbt debug
dbt run --select path:models/staging
dbt snapshot
dbt run
dbt test
```

The staging views must exist before the snapshot runs. The snapshot must exist before `dim_customer` is built. A successful local project package does not prove that your private Snowflake connection or warehouse execution has succeeded; retain screenshots of your own passing run and tests.

## 5. Tableau

Connect Tableau to the Snowflake target schema (default `ANALYTICS`). Use `FCT_ORDER_LINE` as the central table and relate the five dimensions using:

- `customer_key` → `dim_customer.customer_key`
- `restaurant_key` → `dim_restaurant.restaurant_key`
- `menu_item_key` → `dim_menu_item.menu_item_key`
- `driver_key` → `dim_driver.driver_key`
- `date_key` → `dim_date.date_key`

Do not use raw source tables for the dashboard. Do not sum `TIP` from the line-grain fact.

## 6. Tests

The project includes more than eight checks: uniqueness and not-null checks for keys, accepted-value checks for known categories/statuses, relationships from the fact to dimensions, and custom SQL checks for grain, row counts, and nonnegative measures. YAML comments explain the business reason and downstream consequence for the tests.

## 7. Analytical queries

`analyses/analytical_queries.sql` contains three queries against the completed star schema: category ranking with `DENSE_RANK`, cumulative daily sales with a running `SUM`, and day-over-day comparison with `LAG`. Each starts with a business question.

## 8. Before submitting

- Confirm your Snowflake profile works with `dbt debug`.
- Run staging, snapshot, marts, and tests in the order above.
- Inspect `target/` only for local compilation artifacts; do not submit credentials.
- Save screenshots of the dbt DAG, successful run, passing tests, and query results.
- Review each model and test so you can explain its purpose in your own words during the project defense.
