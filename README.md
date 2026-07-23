# Retail Analytics End-to-End ETL Data Warehouse

## Executive Summary

This project delivers an end-to-end **data engineering portfolio** that integrates CRM and ERP extracts into a governed sales data mart. It combines a SQL Server Medallion implementation with a reproducible dbt/DuckDB path for automated testing and CI validation, plus migration templates for Snowflake, Azure Data Factory and Terraform.

The implementation follows a **Medallion Architecture (Bronze / Silver / Gold)** using SQL Server, with a star schema in the Gold layer. The dbt path materialises tested analytical models locally so the same transformation logic can be validated in GitHub Actions.

## Engineering capabilities demonstrated

- SQL Server/T-SQL ETL with `BULK INSERT`, stored procedures, runtime timing and error handling
- CRM/ERP CSV integration, typing, date validation, standardisation, deduplication and reconciliation
- Data warehouse modelling with Bronze, Silver and Gold layers and a star schema
- dbt models, documentation, schema tests and custom data-quality tests
- Reproducible local execution with Docker and automated CI/CD quality gates through GitHub Actions
- Structured pipeline execution logs and source validation checks
- Snowflake warehouse/stage/load templates, Azure Data Factory orchestration template and Terraform storage IaC example
- Data lineage, data dictionary, governance, secrets and security boundaries

## Run the enhanced pipeline

```bash
python scripts/validate_csv_sources.py
pip install -r requirements.txt
dbt build --profiles-dir .
```

Or run the local containerised path:

```bash
export MSSQL_SA_PASSWORD='use-a-local-development-password'
docker compose -f docker/docker-compose.yml run --rm dbt
```

The dbt build creates `target/retail_analytics.duckdb`, runs model tests, and materialises `dim_customers`, `dim_products` and `fct_sales`. The original SQL Server path remains available through the scripts in `sql/`.


---

## Business Context

In many organisations, sales and customer insights depend on data sourced from multiple operational systems, commonly CRM and ERP platforms. While these systems are essential for daily operations, they are typically **not designed for analytics consumption**.

Common challenges observed in such environments include:

* Duplicate customer and product records across systems
* Inconsistent identifiers and naming conventions
* Missing or invalid attributes (e.g. dates, prices, locations)
* No single source of truth for sales reporting

Without a unified data warehouse, analysts and stakeholders face significant friction producing accurate, consistent, and scalable insights.

---

## Problem Statement

The absence of a structured data warehouse makes it difficult to:

* Produce reliable sales metrics
* Perform consistent customer and product analysis
* Scale BI dashboards and ad-hoc reporting
* Maintain confidence in analytical outputs

This project addresses these issues by designing and implementing a **layered ETL pipeline** that consolidates CRM and ERP data into a centralised, analytics-ready sales data mart.

---

## High-Level Architecture

The solution is implemented using a Medallion Architecture:

* **Bronze Layer** – Raw ingestion of CRM and ERP data with no transformations
* **Silver Layer** – Cleansed and standardised datasets with data quality rules applied
* **Gold Layer** – Business-ready views optimised for analytics consumption

This layered approach improves:

* Data reliability
* Traceability and lineage
* Maintainability and extensibility

<img width="1231" height="301" alt="High Level Architecture" src="https://github.com/user-attachments/assets/cab57861-b23d-43e6-be2d-3317100faec0" />


---

## Data Flow & Lineage

Data flows from source systems (CRM and ERP) into the Bronze layer as raw tables. Each dataset is then processed through the Silver layer, where cleansing, standardisation, and enrichment logic is applied. Finally, curated Gold views are created for analytics consumption.

This design ensures:

* Clear end-to-end data lineage
* Separation of raw data from business logic
* Easier debugging and auditing

---

## Data Integration

CRM and ERP systems contain complementary information:

* **CRM**: Sales transactions, customer master data, product master data
* **ERP**: Additional customer attributes, geographic information, and product categories

These datasets are integrated in the Silver layer using consistent business keys before being modelled into fact and dimension structures in the Gold layer.

---

## Sales Data Mart (Gold Layer)

The Gold layer is modelled as a **star schema** optimised for analytics and BI reporting.
<img width="631" height="361" alt="Schema" src="https://github.com/user-attachments/assets/74776f38-7d31-40a3-ae38-bd8732832265" />


### Fact Table

* **fact_sales**

  * Order number
  * Order, shipping, and due dates
  * Quantity and price
  * Sales amount (calculated)

**Business Metric:**

* `Sales Amount = Quantity × Price`

### Dimension Tables

* **dim_customers** – Consolidated customer attributes (CRM + ERP)
* **dim_products** – Consolidated, effective-dated product and category attributes

This model supports performant slicing and dicing across customers, products, and time.

---

## ETL Design Decisions

Key design decisions made in this project include:

* **Batch processing** to simplify orchestration and ensure repeatable loads
* **Full load with truncate & insert** to prioritise data consistency over incremental complexity
* **Stored procedures** to encapsulate transformation logic and improve maintainability
* **Gold layer implemented as views** to support flexible BI, ad-hoc SQL, and analytics workloads

These choices reflect common trade-offs made in small-to-medium scale analytics platforms.

---

## Data Quality & Transformations

Transformations applied in the Silver layer include:

* Data cleansing (handling missing and invalid values)
* Standardisation and normalisation
* De-duplication
* Derived columns and enrichment

The goal is to ensure downstream consumers interact only with **trusted, analytics-ready data**.

---

## Skills Demonstrated

This project demonstrates practical capability across:

* SQL-based ETL development
* Data warehouse design (Medallion Architecture)
* Data cleansing and standardisation
* Star schema data modelling
* Cross-system data integration (CRM & ERP)
* Analytics-ready data delivery

---

## Potential Enhancements

The following are deliberately documented as migration work rather than claimed production deployments:

* Incremental loading and Change Data Capture (CDC)
* Execution against a real Snowflake account
* Deployment of the Azure Data Factory and Terraform templates in an approved cloud subscription
* Secrets management, role-based access and production alert routing

See `docs/ARCHITECTURE.md`, `docs/DATA_DICTIONARY.md` and `docs/DATA_GOVERNANCE.md` for the design and boundaries.

---

## Summary

This project showcases a **realistic, end-to-end SQL ETL workflow** designed to bridge the gap between operational systems and analytics consumption.
