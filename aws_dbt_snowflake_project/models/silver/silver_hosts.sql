{{ config(
    materialized = 'incremental',
    unique_key = 'host_id'
) }}

SELECT 
    host_id,
    replace(host_name,' ','_') AS host_name,
    host_since,
    is_superhost,
    response_rate,
    case when response_rate < 50 then 'LOW'
    when response_rate < 75 then 'MEDIUM'
    else 'HIGH'
    end as response_rate_quality,
    created_at
FROM {{ ref('bronze_hosts') }}

{% if is_incremental() %}
WHERE created_at >
    (SELECT max(created_at) FROM {{ this }})
{% endif %}