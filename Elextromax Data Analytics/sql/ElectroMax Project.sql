-- ============================================================
-- ElektroMax Database Schema
-- SQL for Beginners - Part 1
-- ============================================================
-- Table creation order matters: dimensions first, then fact
-- (because FACT_SALES has FOREIGN KEYs to all dimension tables)

-- Drop old tables if starting over from scratch
DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_products;
DROP TABLE IF EXISTS dim_time;
DROP TABLE IF EXISTS dim_customers;
DROP TABLE IF EXISTS dim_stores;
DROP TABLE IF EXISTS dim_employees;
DROP TABLE IF EXISTS dim_promotions;

-- ============================================================
-- DIMENSION TABLES
-- ============================================================

CREATE TABLE dim_products (
    product_id       INT PRIMARY KEY,
    product_code     VARCHAR(30),
    product_name     VARCHAR(100),
    category         VARCHAR(50),
    subcategory      VARCHAR(50),
    brand            VARCHAR(50),
    type             VARCHAR(50),
    size             VARCHAR(30),
    watt             INT,
    color            VARCHAR(30),
    warranty_years   INT,
    regular_price    BIGINT,
    cost_price       BIGINT,
    active_status    SMALLINT
);

CREATE TABLE dim_time (
    time_id              INT PRIMARY KEY,
    date                 DATE,
    day                  VARCHAR(20),
    day_number           INT,
    week_number          INT,
    month                VARCHAR(20),
    month_number         INT,
    quarter              VARCHAR(5),
    semester             VARCHAR(5),
    year                 INT,
    is_weekend           SMALLINT,
    is_online_sale_day   SMALLINT,
    is_national_holiday  SMALLINT
);

CREATE TABLE dim_customers (
    customer_id        INT PRIMARY KEY,
    customer_code      VARCHAR(20),
    customer_name      VARCHAR(100),
    gender             VARCHAR(20),
    birth_date         DATE,
    age_group          VARCHAR(20),
    city               VARCHAR(50),
    province           VARCHAR(50),
    segment            VARCHAR(20),
    registration_date  DATE,
    email              VARCHAR(100),
    phone_number       VARCHAR(30),
    is_member          SMALLINT
);

CREATE TABLE dim_stores (
    store_id         INT PRIMARY KEY,
    store_code       VARCHAR(20),
    store_name       VARCHAR(100),
    store_type       VARCHAR(30),
    format           VARCHAR(30),
    city             VARCHAR(50),
    province         VARCHAR(50),
    area             VARCHAR(30),
    region           VARCHAR(30),
    area_sqm         INT,
    opening_date     DATE,
    store_status     VARCHAR(20),
    monthly_target   BIGINT
);

CREATE TABLE dim_employees (
    employee_id        INT PRIMARY KEY,
    employee_code      VARCHAR(20),
    employee_name      VARCHAR(100),
    position           VARCHAR(30),
    department         VARCHAR(30),
    store_id           INT REFERENCES dim_stores(store_id),
    hire_date          DATE,
    employment_status  VARCHAR(20)
);

CREATE TABLE dim_promotions (
    promotion_id     INT PRIMARY KEY,
    promotion_code   VARCHAR(30),
    promotion_name   VARCHAR(100),
    promotion_type   VARCHAR(30),
    discount_pct     INT,
    min_purchase     BIGINT,
    start_date       DATE,
    end_date         DATE,
    is_active        SMALLINT
);

-- ============================================================
-- FACT TABLE
-- ============================================================

CREATE TABLE fact_sales (
    sales_id            INT PRIMARY KEY,
    product_id          INT REFERENCES dim_products(product_id),
    time_id             INT REFERENCES dim_time(time_id),
    customer_id         INT REFERENCES dim_customers(customer_id),
    store_id            INT REFERENCES dim_stores(store_id),
    employee_id         INT REFERENCES dim_employees(employee_id),
    promotion_id        INT REFERENCES dim_promotions(promotion_id),
    quantity            INT,
    unit_price          BIGINT,
    total_price         BIGINT,
    discount_pct        NUMERIC(5,2),
    discount_amount     BIGINT,
    net_total           BIGINT,
    cogs                BIGINT,
    gross_profit        BIGINT,
    payment_method      VARCHAR(30),
    transaction_status  VARCHAR(20)
);
