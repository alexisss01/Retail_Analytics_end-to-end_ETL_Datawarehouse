select
    trim(sls_ord_num) as order_number,
    trim(sls_prd_key) as product_number,
    cast(sls_cust_id as integer) as customer_id,
    try_strptime(cast(sls_order_dt as varchar), '%Y%m%d')::date as order_date,
    try_strptime(cast(sls_ship_dt as varchar), '%Y%m%d')::date as shipping_date,
    try_strptime(cast(sls_due_dt as varchar), '%Y%m%d')::date as due_date,
    cast(sls_sales as decimal(18,2)) as source_sales,
    cast(sls_quantity as integer) as quantity,
    cast(sls_price as decimal(18,2)) as source_price
from read_csv_auto('datasets/source_crm/sales_details.csv', header=true)
