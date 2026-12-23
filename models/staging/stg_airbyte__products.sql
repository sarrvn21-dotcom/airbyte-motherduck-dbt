with source as (
    select * from {{ source('airbyte_sample_data', 'products') }}
)

select
    cast(id as bigint) as product_id,
    trim(make) as product_make,
    trim(model) as product_model,
    cast(year as integer) as product_year,
    cast(price as decimal(10, 2)) as unit_price,
    cast(created_at as timestamp) as created_at,
    _airbyte_extracted_at
from source
where id is not null
