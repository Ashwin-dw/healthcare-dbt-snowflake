{% snapshot insurance_claims_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='claim_id',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}

SELECT *
FROM {{ ref('stg_insurance_claims') }}

{% endsnapshot %}
