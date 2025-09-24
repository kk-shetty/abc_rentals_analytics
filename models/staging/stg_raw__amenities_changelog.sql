WITH source AS (
    SELECT
        *
    FROM
        {{ source('raw', 'amenities_changelog') }}
),
renamed AS (
    SELECT
        listing_id,
        cast(change_at AS date) AS change_at,
    parse_json(amenities) AS amenities
FROM
    source
)
SELECT
    *
FROM
    renamed
