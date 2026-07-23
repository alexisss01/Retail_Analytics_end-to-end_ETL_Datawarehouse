select
    cast(cst_id as integer) as customer_id,
    trim(cst_key) as customer_number,
    trim(cst_firstname) as first_name,
    trim(cst_lastname) as last_name,
    upper(trim(cst_marital_status)) as marital_status_code,
    upper(trim(cst_gndr)) as gender_code,
    try_cast(cst_create_date as date) as create_date
from read_csv_auto('datasets/source_crm/cust_info.csv', header=true)
where cst_id is not null
