# Engineering architecture

```text
CRM / ERP CSV extracts
        |
        v
Bronze landing (raw SQL Server tables or cloud stage)
        |
        v
Silver cleansing, typing, standardisation and reconciliation
        |
        v
Gold star schema (dim_customers, dim_products, fct_sales)
        |
        +--> BI / SQL analysis
        +--> dbt models and tests
        +--> CI quality gate and execution artifacts
```

## Current runnable path

The repository supports a local dbt/DuckDB path for reproducible builds in CI and retains the SQL Server path for the original Medallion implementation.

## Cloud migration path

- Azure Data Factory template represents orchestration from CSV storage to the warehouse.
- Snowflake SQL provides warehouse, schema, file-format and staged ingestion patterns.
- Terraform provisions the private Azure storage landing zone example.

These cloud files are deliberately parameterised and are not presented as an already deployed production environment.
