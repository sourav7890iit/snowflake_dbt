{{ config(materialized='incremental') }}

{% set incremental_col = 'CREATED_AT' %}

select *
from {{ source('staging', 'listings') }}

{% if is_incremental() %}
where {{ incremental_col }} >
    (
        select coalesce(max({{ incremental_col }}), timestamp '1900-01-01')
        from {{ this }}
    )
{% endif %}