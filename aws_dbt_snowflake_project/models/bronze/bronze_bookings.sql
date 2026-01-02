
{% set incremental_flag=1 %}
{% set incremenal_col='CREATED_AT' %}

select * from {{ source('staging', 'bookings') }}

{% if incremental_flag %}
where {{ incremenal_col }} >
 (select
 coalesce(max({{ incremenal_col }}), '1900-01-01') from {{ ref('bronze_bookings') }})
{% endif %}