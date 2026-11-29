select
    c.claim_id,
    c.patient_id,
    p.first_name || ' ' || p.last_name as patient_name,
    p.city as patient_city,
    p.state as patient_state,
    c.provider_id,
    pr.provider_name,
    pr.specialty as provider_specialty,
    c.claim_date,
    c.claim_amount,
    c.claim_status,
    c.claim_updated_at
from {{ ref('stg_claims') }} c
inner join {{ ref('stg_patients') }} p on c.patient_id = p.patient_id
inner join {{ ref('stg_providers') }} pr on c.provider_id = pr.provider_id
