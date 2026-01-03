{{ config(materialized='incremental', unique_key='listing_id') }}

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
    {{ tag('price_per_night') }} AS price_per_night,
    created_at
FROM {{ ref('bronze_listings') }}