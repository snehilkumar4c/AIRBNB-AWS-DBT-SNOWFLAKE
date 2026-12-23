

-- {% set cols = ["BOOKING_ID", "BOOKING_AMOUNT", "NIGHTS_BOOKED"] %}
-- SELECT 
-- {% for col in cols %}
--    {{col}}
--    {% if not loop.last %}, {% endif %}
-- {% endfor %}
-- FROM {{ref ('bronze_bookings')}}

-- {% set incremental_flag = true  %}
-- {% set incremental_data ='CREATED_AT' %}

-- SELECT * FROM {{ source ('staging', 'bookings') }}
-- {% if incremental_flag %}
-- WHERE {{ incremental_data }} > (SELECT MAX({{ incremental_data }}) FROM {{ ref('bronze_bookings') }})
-- {% endif %}

   