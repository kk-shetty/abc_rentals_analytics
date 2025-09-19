with base as (
    select
        *
    from {{ ref('stg_raw__amenities_changelog') }}
),

exploded as (
    select
        listing_id,
        change_at,
        trim(value::string) as amenity_name
    from base,
    lateral flatten(input => parse_json(amenities))
),

versioned as (
    select
        listing_id,
        amenity_name,
        change_at as valid_from,
        lead(change_at) over (
            partition by listing_id, amenity_name
            order by change_at
        ) as next_change_at
    from exploded
),

final as (
    select
        listing_id,
        amenity_name,
        valid_from,
        coalesce(next_change_at, '9999-12-31'::timestamp) as valid_to
    from versioned
)

select * from final

