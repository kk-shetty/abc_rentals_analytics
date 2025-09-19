with source as (
    select * from {{ source('raw', 'calendar') }}
),

renamed as (
    select
        listing_id,
        cast(date as date) as date,
        case when available = 't' then true else false end as is_available,
        reservation_id,
        cast(price as numeric) as listing_price,
        minimum_nights,
        maximum_nights
    from source
)

select * from renamed
