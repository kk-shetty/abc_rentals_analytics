WITH get_available_from AS (
    SELECT
        listing_id,
        date,
        CASE WHEN datediff(day, lag(date) OVER (PARTITION BY listing_id ORDER BY date), date) = 1 THEN
            NULL
        ELSE
            date
        END AS available_from
    FROM
        {{ ref('stg_raw__calendar') }}
    WHERE
        is_available = TRUE
),
grouped_consecutive_availability AS (
    SELECT
        *,
        CASE WHEN available_from IS NULL THEN
            lag(available_from) IGNORE NULLS OVER (PARTITION BY listing_id ORDER BY date)
        ELSE
            available_from
        END AS available_from_grp
    FROM
        get_available_from
),
final AS (
    SELECT
        listing_id,
        date,
        row_number() OVER (PARTITION BY listing_id,
            available_from_grp ORDER BY date) AS availability_streak,
        row_number() OVER (PARTITION BY listing_id,
            available_from_grp ORDER BY date DESC) AS available_nights
FROM
    grouped_consecutive_availability
)
SELECT
    *
FROM
    final
