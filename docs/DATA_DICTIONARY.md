# Data dictionary and lineage

| Layer | Model/table | Grain | Source | Purpose |
|---|---|---|---|---|
| Bronze | `crm_sales_details` | one source sales line | CRM CSV | raw transaction landing |
| Silver | `stg_crm_sales` | one source sales line | Bronze-equivalent CSV staging | parsed dates and typed measures |
| Gold | `fct_sales` | one sales order line | CRM + product/customer dimensions | reconciled analytical fact |
| Gold | `dim_customers` | one customer | CRM + ERP customer/location | governed customer attributes |
| Gold | `dim_products` | one product version | CRM + ERP category | effective-dated product attributes |

## Key business rules

- `sales_amount = quantity × unit_price` when the source sales value is missing or inconsistent.
- CRM is the primary source for customer gender; ERP is used as a fallback.
- ERP customer identifiers with the `NAS` prefix are normalised before joining.
- Product facts join to the effective-dated product version valid on the order date.
- Gold facts must resolve to both a product and customer key.
