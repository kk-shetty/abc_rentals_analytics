/*
Business Question:
Write a query to find the total revenue and percentage of revenue by month
segmented by whether or not air conditioning exists on the listing.
*/

with monthly_revenue_by_amenity as (
    select 
        date_trunc('month', date) as month,
        has_air_conditioning,
        sum(listing_price) as revenue
    from {{ ref('listing_daily') }}
    where reservation_id is not null
    group by 1, 2
)
select 
    month,
    has_air_conditioning,
    revenue,
    sum(revenue) over (partition by month) as total_monthly_revenue,
    round(100.0 * revenue / sum(revenue) over (partition by month), 2) as revenue_pct
from monthly_revenue_by_amenity
order by 1, 2;
