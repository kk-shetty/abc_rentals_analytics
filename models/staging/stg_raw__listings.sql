WITH source AS (
    SELECT
        *
    FROM
        {{ source('raw', 'listings') }}
),
renamed AS (
    SELECT
        id AS listing_id,
        NAME AS listing_name,
        host_id,
        host_name,
        CAST(host_since AS date) AS host_since,
        host_location,
        PARSE_JSON(host_verifications) AS host_verifications,
        neighborhood,
        property_type,
        room_type,
        accommodates,
        bathrooms_text,
        CAST(bedrooms AS integer) AS bedrooms,
        beds,
        PARSE_JSON(amenities) AS amenities,
        CAST(price AS numeric) AS base_price,
        number_of_reviews,
        CAST(first_review AS date) AS first_review,
        CAST(last_review AS date) AS last_review,
        CAST(review_scores_rating AS float) AS review_scores_rating
    FROM
        source
)
SELECT
    *
FROM
    renamed
