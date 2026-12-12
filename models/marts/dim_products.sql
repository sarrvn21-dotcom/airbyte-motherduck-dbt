select
    row_number() over (order by product_id) as product_sk,
    product_id,
    product_make,
    product_model,
    product_year,
    unit_price as list_price,
    created_at
from {{ ref('stg_airbyte__products') }}
