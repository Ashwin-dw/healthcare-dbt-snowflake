select
    trim(claim_id) as claim_id,
    trim(patient_id) as patient_id,
    trim(provider_id) as provider_id,
    try_to_date(claim_date) as claim_date,
    try_to_decimal(claim_amount, 12, 2) as claim_amount,
    upper(trim(claim_status)) as claim_status,
    try_to_timestamp_ntz(claim_updated_at) as claim_updated_at
from {{ ref('raw_claims') }}
where claim_id is not null
