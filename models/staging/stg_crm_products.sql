select
    cast(prd_id as integer) as product_id,
    trim(prd_key) as product_key_raw,
    trim(prd_nm) as product_name,
    cast(prd_cost as integer) as cost,
    upper(trim(prd_line)) as product_line_code,
    try_cast(prd_start_dt as date) as start_date,
    try_cast(prd_end_dt as date) as end_date
from read_csv_auto('datasets/source_crm/prd_info.csv', header=true)
