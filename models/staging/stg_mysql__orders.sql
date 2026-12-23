with source as (
    select * from {{ source('mysql_ecommerce', 'orders') }}
)

select
    cast(order_id as bigint) as order_id,
    cast(user_id as bigint) as user_id,
    cast(website_session_id as bigint) as website_session_id,
    cast(primary_product_id as bigint) as primary_product_id,
    cast(items_purchased as integer) as items_purchased,
    cast(price_usd as decimal(10, 2)) as price_usd,
    cast(cogs_usd as decimal(10, 2)) as cogs_usd,
    cast(price_usd - cogs_usd as decimal(10, 2)) as margin_usd,
    cast(created_at as timestamp) as created_at
from source
where order_id is not null
