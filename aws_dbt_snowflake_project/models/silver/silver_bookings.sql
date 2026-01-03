{{ config(materialized='incremental') 
keys='BOOKING_ID'}}

SELECT 
    booking_id,
    listing_id,
    BOOKING_DATE,
    {{ multiply('night_booked', 'booking_amount', 2) }} 
    as total_amount,
    cleaning_fee , 
    service_fee , 
    booking_status,
    created_at
    from {{ ref('bronze_bookings') }}
{% if is_incremental() %}
WHERE created_at >
    (SELECT max(created_at) FROM {{ this }})
{% endif %}