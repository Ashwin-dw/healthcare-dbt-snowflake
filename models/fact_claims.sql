{{
    config(
        materialized='incremental',
        unique_key='claim_id',
        on_schema_change='sync_all_columns'
    )
}}

select
    {{ surrogate_key(['claim_id']) }} as claim_key,
    claim_id, patient_id, provider_id, claim_date, claim_amount,
    claim_status, claim_updated_at, current_timestamp() as dbt_loaded_at
from {{ ref('int_claims_enriched') }}

{% if is_incremental() %}
where claim_updated_at > (
    select coalesce(max(claim_updated_at), '1900-01-01'::timestamp_ntz)
    from {{ this }}
)
{% endif %}
