select
    regexp_replace(trim(CID), '^NAS', '') as customer_number,
    try_cast(BDATE as date) as birth_date,
    upper(trim(GEN)) as gender_code
from read_csv_auto('datasets/source_erp/CUST_AZ12.csv', header=true)
