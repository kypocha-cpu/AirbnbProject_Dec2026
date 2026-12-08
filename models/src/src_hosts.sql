with raw_hosts as (
    select *
    from {{source('my_source', 'my_hosts') }}
)
select
    id as host_id,
    name as host_name,
    is_superhost,
    created_at,
    updated_at
from raw_hosts