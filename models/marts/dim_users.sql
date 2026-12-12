select
    row_number() over (order by user_id) as user_sk,
    user_id,
    full_name,
    email,
    age,
    gender,
    occupation,
    academic_degree,
    nationality,
    created_at
from {{ ref('stg_airbyte__users') }}
