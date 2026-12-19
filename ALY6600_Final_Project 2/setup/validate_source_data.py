"""Basic local validation for the five provided source CSV files.
Run from the project root: python setup/validate_source_data.py
Requires pandas: python -m pip install pandas
"""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1] / "source_data"
files = {
    "customers": "fp_customers.csv",
    "drivers": "fp_drivers.csv",
    "menu_items": "fp_menu_items.csv",
    "restaurants": "fp_restaurants.csv",
    "orders": "fp_orders.csv",
}
data = {name: pd.read_csv(ROOT / filename) for name, filename in files.items()}

for name, frame in data.items():
    print(f"{name}: {len(frame):,} rows")

orders = data["orders"]
print(f"distinct orders: {orders.order_id.nunique():,}")
print(f"distinct order/item pairs: {orders[['order_id', 'item_id']].drop_duplicates().shape[0]:,}")
print(f"repeated order/item rows to consolidate: {orders.duplicated(['order_id', 'item_id']).sum():,}")

checks = [
    ("customer_id", "customers"),
    ("restaurant_id", "restaurants"),
    ("driver_id", "drivers"),
    ("item_id", "menu_items"),
]
for key, dimension in checks:
    missing = (~orders[key].isin(data[dimension][key])).sum()
    print(f"unmatched {key}: {missing:,}")
    if missing:
        raise SystemExit(f"ERROR: {missing} unmatched {key} values")

if orders.duplicated(["order_id", "item_id"]).sum() != 23:
    raise SystemExit("Review changed order/item duplicate count before relying on the documented 4,988-row fact grain.")
print("Source checks completed. Review missing-value assumptions in README before loading.")
