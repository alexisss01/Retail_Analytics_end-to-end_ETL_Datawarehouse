select *
from {{ ref('fct_sales') }}
where product_key is null
   or customer_key is null
