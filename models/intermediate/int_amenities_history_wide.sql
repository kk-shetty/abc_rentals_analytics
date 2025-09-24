WITH history_long AS (
    SELECT
        *
    FROM
        {{ ref('int_amenities_history_long') }}
),
pivot AS (
    SELECT
        listing_id,
        valid_from,
        valid_to 
        {{ pivot_amenities('int_amenities_history_long') }}
    FROM
        history_long
    GROUP BY
        listing_id,
        valid_from,
        valid_to
)
SELECT
    *
FROM
    pivot
