with source as (
    select * from {{ source('raw', 'listings') }}
),

renamed as (
    select
        id as listing_id,
        name as listing_name,
        host_id,
        host_name,
        cast(host_since as date) as host_since,
        host_location,
        parse_json(host_verifications) as host_verifications,
        neighborhood,
        property_type,
        room_type,
        accommodates,
        bathrooms_text,
        cast(bedrooms as integer) as bedrooms,
        beds,
        parse_json(amenities) as amenities,
        cast(price as numeric) as base_price,
        number_of_reviews,
        cast(first_review as date) as first_review,
        cast(last_review as date) as last_review,
        cast(review_scores_rating as float) as review_scores_rating
    from source
)

select * from renamed
