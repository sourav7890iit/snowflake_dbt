{{ config(
    materialized = 'incremental',
    unique_key = 'BOOKING_ID'
) }}

SELECT 
    booking_id,
    listing_id,
    booking_date,
    {{ multiply('nights_booked', 'booking_amount', 2) }} AS total_amount,
    cleaning_fee, 
    service_fee, 
    booking_status,
    created_at
FROM {{ ref('bronze_bookings') }}

{% if is_incremental() %}
WHERE created_at >
    (SELECT max(created_at) FROM {{ this }})
{% endif %}
