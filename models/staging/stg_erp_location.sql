select
    replace(trim(CID), '-', '') as customer_number,
    nullif(trim(CNTRY), '') as country_code
from read_csv_auto('datasets/source_erp/LOC_A101.csv', header=true)
