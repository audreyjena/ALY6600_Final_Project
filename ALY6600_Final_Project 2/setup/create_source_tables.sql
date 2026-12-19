-- Create these source tables in the Snowflake schema selected for DBT_SOURCE_SCHEMA.
-- Then load the matching CSV files from source_data/ using Snowsight's Load Data workflow.

create or replace table FP_CUSTOMERS (
  CUSTOMER_ID number, FIRST_NAME varchar(100), LAST_NAME varchar(100), EMAIL varchar(200),
  PHONE varchar(50), ZIP varchar(20), CITY varchar(100), STATE varchar(20),
  LOYALTY_TIER varchar(30), SIGNUP_DATE date
);

create or replace table FP_DRIVERS (
  DRIVER_ID number, DRIVER_NAME varchar(150), VEHICLE_TYPE varchar(50),
  REGION varchar(100), HIRE_DATE date, STATUS varchar(30)
);

create or replace table FP_MENU_ITEMS (
  ITEM_ID number, RESTAURANT_ID number, ITEM_NAME varchar(150),
  ITEM_CATEGORY varchar(50), BASE_PRICE number(10,2)
);

create or replace table FP_RESTAURANTS (
  RESTAURANT_ID number, RESTAURANT_NAME varchar(150), CUISINE varchar(80),
  ZIP varchar(20), CITY varchar(100), STATE varchar(20),
  COMMISSION_RATE number(6,4), IS_ACTIVE boolean
);

create or replace table FP_ORDERS (
  ORDER_ID number, ORDER_DATETIME timestamp_ntz, CUSTOMER_ID number,
  CUSTOMER_NAME varchar(200), CUSTOMER_EMAIL varchar(200), CUSTOMER_CITY varchar(100),
  CUSTOMER_ZIP varchar(20), CUSTOMER_STATE varchar(20), RESTAURANT_ID number,
  RESTAURANT_NAME varchar(150), RESTAURANT_CUISINE varchar(80), DRIVER_ID number,
  ITEM_ID number, ITEM_NAME varchar(150), ITEM_CATEGORY varchar(50),
  UNIT_PRICE number(10,2), QUANTITY number, LINE_TOTAL number(12,2),
  DISCOUNT number(12,2), TIP number(12,2), PAYMENT_METHOD varchar(40), ORDER_STATUS varchar(40)
);
