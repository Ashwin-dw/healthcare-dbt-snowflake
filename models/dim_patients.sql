select
    {{ surrogate_key(['patient_id']) }} as patient_key,
    patient_id, first_name, last_name, date_of_birth, gender, city, state,
    updated_at as source_updated_at
from {{ ref('stg_patients') }}
qualify row_number() over (
    partition by patient_id order by updated_at desc nulls last
) = 1
