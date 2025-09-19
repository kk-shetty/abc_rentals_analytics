with source as (
    select * from {{ source('raw', 'generated_reviews') }}
),

renamed as (
    select
        id as review_id,
        listing_id,
        review_score,
        cast(review_date as date) as review_date
    from source
)

select * from renamed
