with matched as (
    select
        s.*,
        p.product_key,
        c.customer_key,
        row_number() over (
            partition by s.order_number
            order by case when s.order_date >= p.start_date
                               and (p.end_date is null or s.order_date <= p.end_date)
                          then 0 else 1 end,
                     p.start_date desc nulls last
        ) as match_rank
    from {{ ref('stg_crm_sales') }} s
    left join {{ ref('dim_products') }} p on s.product_number = p.product_number
    left join {{ ref('dim_customers') }} c on s.customer_id = c.customer_id
)
select
    order_number,
    product_key,
    customer_key,
    order_date,
    shipping_date,
    due_date,
    case when source_sales is null or source_sales <= 0
              or source_sales <> quantity * abs(source_price)
         then quantity * abs(source_price)
         else source_sales end as sales_amount,
    quantity,
    case when source_price is null or source_price <= 0
         then nullif(source_sales, 0) / nullif(quantity, 0)
         else source_price end as unit_price
from matched
where match_rank = 1
