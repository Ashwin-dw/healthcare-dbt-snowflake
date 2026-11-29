select
    trim(patient_id) as patient_id,
    initcap(trim(first_name)) as first_name,
    initcap(trim(last_name)) as last_name,
    try_to_date(date_of_birth) as date_of_birth,
    upper(trim(gender)) as gender,
    nullif(trim(city), '') as city,
    upper(nullif(trim(state), '')) as state,
    try_to_timestamp_ntz(updated_at) as updated_at
from {{ ref('raw_patients') }}
where patient_id is not null
