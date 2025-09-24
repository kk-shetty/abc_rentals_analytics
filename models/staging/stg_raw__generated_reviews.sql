WITH source AS (
    SELECT
        *
    FROM
        {{ source('raw', 'generated_reviews') }}
),
renamed AS (
    SELECT
        id AS review_id,
        listing_id,
        review_score,
        cast(review_date AS date) AS review_date
FROM
    source
)
SELECT
    *
FROM
    renamed
