# Data governance and security notes

## Source handling

- CRM and ERP extracts are treated as raw source evidence and are not edited in place.
- Bronze retains source-shaped data; cleansing and business rules are applied downstream.
- The project uses synthetic/publicly shareable sample data. Do not add employer, customer, credential or production extracts.

## Quality controls

- Required headers and non-empty files are checked before transformation.
- Silver transformations standardise identifiers, dates, categories and demographic codes.
- dbt tests cover key uniqueness, not-null fields, fact/dimension connectivity and sales reconciliation.
- Failed checks are intended to stop the CI build and create an auditable failure signal.

## Access and secrets

- Cloud credentials, storage integrations and passwords must be supplied through environment variables or a secret manager.
- `profiles.yml` is local-only; commit only `profiles.yml.example`.
- Azure storage containers are private by default in the Terraform example.

## Known limitations

- The local SQL Server Gold layer remains implemented as views.
- The dbt local target is DuckDB for reproducible CI; the Snowflake profile and SQL templates are migration-ready but require a real Snowflake account to execute.
- The Azure Data Factory and Terraform files are parameterised templates, not a deployed cloud environment.
