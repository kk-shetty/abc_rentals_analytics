/*
Business Question:
Find the average price increase for each neighborhood from July 12th 2021 to July 11th 2022.
*/

with base as (
    select
        neighborhood,
        date,
        listing_price
    from {{ ref('listing_daily') }}
    where date in ('2021-07-12'::date, '2022-07-11'::date)
),

agg as (
    select
        neighborhood,
        date,
        avg(listing_price) as avg_price
    from base
    group by neighborhood, date
),

reshaped as (
    select
        neighborhood,
        max(case when date = '2021-07-12' then avg_price end) as avg_price_2021,
        max(case when date = '2022-07-11' then avg_price end) as avg_price_2022
    from agg
    group by neighborhood
)

select
    neighborhood,
    avg_price_2021,
    avg_price_2022,
    (avg_price_2022 - avg_price_2021) as avg_price_increase,
    100 * (avg_price_2022 - avg_price_2021) / avg_price_2021 as avg_inc_pct
from reshaped
order by avg_price_increase desc;
