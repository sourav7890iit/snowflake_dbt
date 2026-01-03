{{ config(
    materialized = 'incremental',
    unique_key = 'listing_id'
) }}

SELECT 
    listing_id,
    listing_name,
    property_type,
    room_type,
    city,
    country,
    accommodates,
    bedrooms,
    bathrooms,
    price_per_night,
    {{ tag('price_per_night') }} AS tag_price_per_night,
    created_at
FROM {{ ref('bronze_listings') }}

{% if is_incremental() %}
WHERE created_at >
    (SELECT max(created_at) FROM {{ this }})
{% endif %}