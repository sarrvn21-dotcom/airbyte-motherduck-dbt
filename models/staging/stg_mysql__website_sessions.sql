with source as (
    select * from {{ source('mysql_ecommerce', 'website_sessions') }}
)

select
    cast(website_session_id as bigint) as website_session_id,
    cast(user_id as bigint) as user_id,
    coalesce(nullif(trim(utm_source), ''), 'direct') as utm_source,
    coalesce(nullif(trim(utm_campaign), ''), 'none') as utm_campaign,
    coalesce(nullif(trim(device_type), ''), 'unknown') as device_type,
    cast(is_repeat_session as integer) as is_repeat_session,
    cast(created_at as timestamp) as session_created_at
from source
where website_session_id is not null
