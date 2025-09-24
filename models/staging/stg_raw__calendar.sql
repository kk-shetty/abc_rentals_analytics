WITH source AS (
    SELECT
        *
    FROM
        {{ source('raw', 'calendar') }}
),
renamed AS (
    SELECT
        listing_id,
        cast(date AS date) AS date,
    CASE WHEN available = 't' THEN
        TRUE
    ELSE
        FALSE
    END AS is_available,
    reservation_id,
    cast(price AS numeric) AS listing_price,
    minimum_nights,
    maximum_nights
FROM
    source
)
SELECT
    *
FROM
    renamed
