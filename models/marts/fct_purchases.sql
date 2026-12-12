with enriched     as (select * from {{ ref('int_purchases_enriched') }}),
     dim_users    as (select user_sk, user_id from {{ ref('dim_users') }}),
     dim_products as (select product_sk, product_id from {{ ref('dim_products') }})

select
    e.purchase_id,
    u.user_sk,
    p.product_sk,
    e.purchase_date,
    e.quantity,
    e.unit_price,
    e.gross_amount,
    e.net_amount,
    e.is_returned,
    e.days_to_return
from enriched e
left join dim_users u on e.user_id = u.user_id
left join dim_products p on e.product_id = p.product_id
