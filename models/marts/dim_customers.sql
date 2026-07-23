with ranked as (
    select *, row_number() over (partition by customer_id order by create_date desc nulls last) as rn
    from {{ ref('stg_crm_customers') }}
),
crm as (
    select * from ranked where rn = 1
)
select
    row_number() over (order by crm.customer_id) as customer_key,
    crm.customer_id,
    crm.customer_number,
    crm.first_name,
    crm.last_name,
    coalesce(loc.country_code, 'n/a') as country,
    case crm.marital_status_code when 'S' then 'Single' when 'M' then 'Married' else 'n/a' end as marital_status,
    case when crm.gender_code = 'F' then 'Female' when crm.gender_code = 'M' then 'Male'
         else coalesce(case when upper(erp.gender_code) = 'F' then 'Female' when upper(erp.gender_code) = 'M' then 'Male' end, 'n/a') end as gender,
    erp.birth_date,
    crm.create_date
from crm
left join {{ ref('stg_erp_customer') }} erp using (customer_number)
left join {{ ref('stg_erp_location') }} loc using (customer_number)
