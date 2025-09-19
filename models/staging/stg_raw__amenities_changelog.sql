with source as (
    select * from {{ source('raw', 'amenities_changelog') }}
),

renamed as (
    select
        listing_id,
        cast(change_at as date) as change_at,
        parse_json(amenities) as amenities
    from source
)

select * from renamed
