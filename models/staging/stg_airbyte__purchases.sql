with source as (
    select * from {{ source('airbyte_sample_data', 'purchases') }}
)

select
    cast(id as bigint) as purchase_id,
    cast(user_id as bigint) as user_id,
    cast(product_id as bigint) as product_id,
    cast(purchased_at as timestamp) as purchased_at,
    cast(returned_at as timestamp) as returned_at,
    case when returned_at is not null then true else false end as is_returned,
    _airbyte_extracted_at
from source
