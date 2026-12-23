with orders as (
    select * from {{ ref('stg_mysql__orders') }}
),
sessions as (
    select * from {{ ref('dim_sessions') }}
)

select
    o.order_id,
    s.session_sk,
    o.user_id,
    o.primary_product_id,
    o.items_purchased,
    o.price_usd,
    o.cogs_usd,
    o.margin_usd,
    o.created_at as order_created_at
from orders o
left join sessions s
    on o.website_session_id = s.website_session_id
