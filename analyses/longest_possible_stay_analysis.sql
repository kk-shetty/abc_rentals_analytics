/*
Business Question:
Find the maximum duration one could stay in each listing, based on availability and owner limits.
*/

SELECT
    listing_id,
    date AS available_from,
    available_nights,
    maximum_nights AS maximum_allowed_for_booking,
    least(available_nights, maximum_nights) AS actual_nights_available
    -- row_number() over (partition by listing_id order by least(available_nights, maximum_nights) desc, available_nights desc) as max_availability_order
FROM
    {{ ref('listing_daily') }}
WHERE
    availability_streak = 1
    AND 1 = 1 
QUALIFY row_number() OVER (
    PARTITION BY listing_id 
    ORDER BY least(available_nights, maximum_nights) DESC,
        available_nights DESC) = 1
ORDER BY
    actual_nights_available DESC
