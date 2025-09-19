
with history_long as (
    select *
    from {{ ref('int_amenities_history_long') }}
),

pivot as (
    select
        listing_id,
        valid_from,
        valid_to
        {{ pivot_amenities('int_amenities_history_long') }}
    from history_long
    group by listing_id, valid_from, valid_to
)

select * from pivot