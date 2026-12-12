with source as (
    select * from {{ source('airbyte_sample_data', 'users') }}
)

select
    cast(id as bigint) as user_id,
    trim(name) as full_name,
    lower(trim(email)) as email,
    cast(age as integer) as age,
    trim(gender) as gender,
    trim(occupation) as occupation,
    coalesce(nullif(trim(academic_degree), ''), 'No especificado') as academic_degree,
    trim(nationality) as nationality,
    cast(created_at as timestamp) as created_at,
    _airbyte_extracted_at
from source
