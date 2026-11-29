select
    {{ surrogate_key(['provider_id']) }} as provider_key,
    provider_id, provider_name, specialty, state
from {{ ref('stg_providers') }}
qualify row_number() over (
    partition by provider_id order by provider_name
) = 1
