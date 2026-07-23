with current_products as (
    select *
    from {{ ref('stg_crm_products') }}
)
select
    row_number() over (order by p.start_date, p.product_key_raw) as product_key,
    p.product_id,
    substr(p.product_key_raw, 7) as product_number,
    p.product_name,
    replace(substr(p.product_key_raw, 1, 5), '-', '_') as category_id,
    c.category,
    c.subcategory,
    c.maintenance,
    coalesce(p.cost, 0) as cost,
    case p.product_line_code when 'M' then 'Mountain' when 'R' then 'Road'
         when 'S' then 'Other Sales' when 'T' then 'Touring' else 'n/a' end as product_line,
    p.start_date,
    p.end_date
from current_products p
left join {{ ref('stg_erp_categories') }} c
    on replace(substr(p.product_key_raw, 1, 5), '-', '_') = c.category_id
