WITH base AS (
    SELECT
        *
    FROM
        {{ ref('stg_raw__amenities_changelog') }}
),
exploded AS (
    SELECT
        listing_id,
        change_at,
        trim(value::string) AS amenity_name
FROM
    base,
    LATERAL flatten(input => parse_json(amenities))
),
versioned AS (
    SELECT
        listing_id,
        amenity_name,
        change_at AS valid_from,
        lead(change_at) OVER (PARTITION BY listing_id,
            amenity_name ORDER BY change_at) AS next_change_at
    FROM
        exploded
),
final AS (
    SELECT
        listing_id,
        amenity_name,
        valid_from,
        coalesce(next_change_at, '9999-12-31'::timestamp) AS valid_to
    FROM
        versioned
)
SELECT
    *
FROM
    final
