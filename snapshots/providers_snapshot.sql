{% snapshot providers_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='provider_id',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}

SELECT *
FROM {{ ref('stg_providers') }}

{% endsnapshot %}
