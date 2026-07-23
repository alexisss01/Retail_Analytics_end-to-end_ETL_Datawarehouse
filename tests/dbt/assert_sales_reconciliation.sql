select *
from {{ ref('fct_sales') }}
where sales_amount <> quantity * unit_price
   or sales_amount <= 0
   or quantity <= 0
