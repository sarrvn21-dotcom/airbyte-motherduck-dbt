select
    order_id
from {{ ref('stg_orders') }}
where trim(cast(order_id as varchar)) = ''
