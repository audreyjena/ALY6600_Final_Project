-- DDL matching the dbt mart models. Run in the target Snowflake schema only
-- if you need a documented physical design; dbt creates these tables itself.

create or replace table DIM_CUSTOMER (
  CUSTOMER_KEY varchar(32) not null primary key,
  CUSTOMER_ID number not null,
  FIRST_NAME varchar(100), LAST_NAME varchar(100), CUSTOMER_NAME varchar(205),
  EMAIL varchar(200), PHONE varchar(50), ZIP varchar(20), CITY varchar(100),
  STATE varchar(20), LOYALTY_TIER varchar(30), SIGNUP_DATE date,
  EFFECTIVE_START_AT timestamp_ntz not null,
  EFFECTIVE_END_AT timestamp_ntz,
  IS_CURRENT boolean not null
);

create or replace table DIM_RESTAURANT (
  RESTAURANT_KEY varchar(32) not null primary key,
  RESTAURANT_ID number not null,
  RESTAURANT_NAME varchar(150), CUISINE varchar(80), ZIP varchar(20),
  CITY varchar(100), STATE varchar(20), COMMISSION_RATE number(6,4), IS_ACTIVE boolean
);

create or replace table DIM_MENU_ITEM (
  MENU_ITEM_KEY varchar(32) not null primary key,
  ITEM_ID number not null,
  RESTAURANT_ID number not null,
  ITEM_NAME varchar(150), ITEM_CATEGORY varchar(50), BASE_PRICE number(10,2)
);

create or replace table DIM_DRIVER (
  DRIVER_KEY varchar(32) not null primary key,
  DRIVER_ID number not null,
  DRIVER_NAME varchar(150), VEHICLE_TYPE varchar(50), REGION varchar(100),
  HIRE_DATE date, DRIVER_STATUS varchar(30)
);

create or replace table DIM_DATE (
  DATE_KEY number not null primary key,
  FULL_DATE date not null,
  DAY_OF_MONTH number, DAY_OF_WEEK_NUMBER number, DAY_NAME varchar(20),
  MONTH_NUMBER number, MONTH_NAME varchar(20), QUARTER_NUMBER number,
  YEAR_NUMBER number, WEEK_OF_YEAR number
);

create or replace table FCT_ORDER_LINE (
  ORDER_LINE_KEY varchar(32) not null primary key,
  ORDER_ID_DD number not null,
  CUSTOMER_KEY varchar(32) not null,
  RESTAURANT_KEY varchar(32) not null,
  MENU_ITEM_KEY varchar(32) not null,
  DRIVER_KEY varchar(32),
  DATE_KEY number not null,
  ORDER_DATETIME timestamp_ntz,
  ITEM_ID number not null,
  QUANTITY number not null,
  UNIT_PRICE number(10,2) not null,
  LINE_TOTAL number(12,2) not null,
  DISCOUNT number(12,2),
  TIP number(12,2),
  PAYMENT_METHOD varchar(40),
  ORDER_STATUS varchar(40)
);
