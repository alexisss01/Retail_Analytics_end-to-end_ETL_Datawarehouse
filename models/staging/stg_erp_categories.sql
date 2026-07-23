select
    trim(ID) as category_id,
    trim(CAT) as category,
    trim(SUBCAT) as subcategory,
    trim(cast(MAINTENANCE as varchar)) as maintenance
from read_csv_auto('datasets/source_erp/PX_CAT_G1V2.csv', header=true)
