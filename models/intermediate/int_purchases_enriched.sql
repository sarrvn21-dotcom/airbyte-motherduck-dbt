with purchases as (select * from {{ ref('stg_airbyte__purchases') }}),
     products  as (select * from {{ ref('stg_airbyte__products') }}),
     users     as (select * from {{ ref('stg_airbyte__users') }})

select
    p.purchase_id,
    p.user_id,
    p.product_id,
    u.full_name as user_name,
    u.academic_degree,
    pr.product_make,
    pr.product_model,
    pr.unit_price,
    1 as quantity,
    pr.unit_price as gross_amount,
    case when p.is_returned then 0.00 else pr.unit_price end as net_amount,
    p.is_returned,
    date_diff('day', p.purchased_at, p.returned_at) as days_to_return,
    cast(p.purchased_at as date) as purchase_date,
    p.purchased_at,
    p.returned_at
from purchases p
left join products pr on p.product_id = pr.product_id
left join users u on p.user_id = u.user_id
