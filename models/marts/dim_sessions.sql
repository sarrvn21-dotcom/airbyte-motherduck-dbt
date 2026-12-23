with sessions as (
    select * from {{ ref('stg_mysql__website_sessions') }}
)

select
    md5(cast(website_session_id as varchar)) as session_sk,
    website_session_id,
    user_id,
    utm_source,
    utm_campaign,
    device_type,
    case when is_repeat_session = 1 then true else false end as is_repeat_session,
    session_created_at
from sessions
