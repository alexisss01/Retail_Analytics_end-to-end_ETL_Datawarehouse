-- Snowflake target configuration for the same portfolio data model.
-- Execute with a role that is authorised to create these objects.
create warehouse if not exists RETAIL_WH
    with warehouse_size = 'XSMALL'
    auto_suspend = 60
    initially_suspended = true;

create database if not exists RETAIL_ANALYTICS;
create schema if not exists RETAIL_ANALYTICS.BRONZE;
create schema if not exists RETAIL_ANALYTICS.SILVER;
create schema if not exists RETAIL_ANALYTICS.GOLD;

create file format if not exists RETAIL_ANALYTICS.BRONZE.CSV_FORMAT
    type = CSV
    skip_header = 1
    field_optionally_enclosed_by = '"'
    null_if = ('', 'NULL', 'n/a');

-- A production deployment would use an external stage backed by governed cloud storage.
-- Credentials and storage integrations are intentionally not committed.
