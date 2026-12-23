{{
    config (
        materialized='ephemeral'
    )
}}

WITH listings AS (
    SELECT 
        LISTING_ID,
        PROPERTY_TYPE,
        ROOM_TYPE,
        PRICE_PER_NIGHT_TAG,
        LISTING_CREATED_AT
    FROM {{ref("obt")}}
)

SELECT * FROM listings