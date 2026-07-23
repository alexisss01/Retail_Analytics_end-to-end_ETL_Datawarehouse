-- Parameterised Snowflake ingestion template.
-- Replace the stage name with an approved external stage or internal named stage.
create or replace stage RETAIL_ANALYTICS.BRONZE.RETAIL_STAGE
    file_format = RETAIL_ANALYTICS.BRONZE.CSV_FORMAT;

-- Example pattern; execute per approved source file after it is placed in the stage.
-- copy into RETAIL_ANALYTICS.BRONZE.CRM_SALES_DETAILS
-- from @RETAIL_ANALYTICS.BRONZE.RETAIL_STAGE/sales_details.csv
-- file_format = (format_name = RETAIL_ANALYTICS.BRONZE.CSV_FORMAT)
-- on_error = 'ABORT_STATEMENT';
