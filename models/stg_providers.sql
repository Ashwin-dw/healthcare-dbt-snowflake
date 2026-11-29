select
    trim(provider_id) as provider_id,
    initcap(trim(provider_name)) as provider_name,
    initcap(trim(specialty)) as specialty,
    upper(trim(state)) as state
from {{ ref('raw_providers') }}
where provider_id is not null
