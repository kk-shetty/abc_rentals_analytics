WITH base_calendar AS (
    SELECT
        *
    FROM
        {{ ref('stg_raw__calendar') }}
),

base_listing AS (
    SELECT
        *
    FROM
        {{ ref('stg_raw__listings') }}
),

amenities_versioned_wide AS (
    SELECT
        *
    FROM
        {{ ref('int_amenities_history_wide') }}
),

listing_availability AS (
    SELECT
        *
    FROM
        {{ ref('int_listing_availability_streaks') }}
),

combined AS (
    SELECT
        -- Columns from base calendar
        calendar.listing_id,
        calendar.date,
        calendar.is_available,
        calendar.reservation_id,
        calendar.listing_price,
        CASE
            WHEN calendar.is_available THEN 0
            ELSE calendar.listing_price
        END AS revenue,
        calendar.minimum_nights,
        calendar.maximum_nights,
        -- columns from listings
        listing.listing_name,
        listing.host_id,
        listing.host_name,
        listing.host_since,
        listing.host_location,
        listing.host_verifications,
        listing.neighborhood,
        listing.property_type,
        listing.room_type,
        listing.accommodates,
        listing.bathrooms_text,
        listing.bedrooms,
        listing.beds,
        listing.amenities AS current_amenities,
        listing.base_price,
        listing.number_of_reviews,
        listing.first_review AS first_review_date,
        listing.last_review AS last_review_date,
        listing.review_scores_rating,
        -- columns from listing_availability
        availability.available_nights AS consecutive_nights_available,
        availability.availability_streak,
        least(availability.available_nights, calendar.maximum_nights) AS consecutive_nights_reservable,
        -- columns from amenities_wide
        amenities.has_65_inch_hdtv_with_netflix_hbo_max_amazon_prime_video_standard_cable,
        amenities.has_air_conditioning,
        amenities.has_baby_safety_gates,
        amenities.has_babysitter_recommendations,
        amenities.has_backyard,
        amenities.has_baking_sheet,
        amenities.has_barbecue_utensils,
        amenities.has_bathtub,
        amenities.has_bbq_grill,
        amenities.has_beach_essentials,
        amenities.has_bed_linens,
        amenities.has_board_games,
        amenities.has_body_soap,
        amenities.has_breakfast,
        amenities.has_building_staff,
        amenities.has_cable_tv,
        amenities.has_carbon_monoxide_alarm,
        amenities.has_ceiling_fan,
        amenities.has_childrens_books_and_toys,
        amenities.has_cleaning_products,
        amenities.has_clothing_storage__closet_and_dresser,
        amenities.has_coffee_maker,
        amenities.has_conditioner,
        amenities.has_cooking_basics,
        amenities.has_crib,
        amenities.has_dedicated_workspace,
        amenities.has_dining_table,
        amenities.has_dishes_and_silverware,
        amenities.has_dishwasher,
        amenities.has_dryer,
        amenities.has_electric_stove,
        amenities.has_elevator,
        amenities.has_essentials,
        amenities.has_ethernet_connection,
        amenities.has_extra_pillows_and_blankets,
        amenities.has_fire_extinguisher,
        amenities.has_first_aid_kit,
        amenities.has_free_parking_on_premises,
        amenities.has_free_street_parking,
        amenities.has_freezer,
        amenities.has_hair_dryer,
        amenities.has_hangers,
        amenities.has_heating,
        amenities.has_host_greets_you,
        amenities.has_hot_tub,
        amenities.has_hot_water,
        amenities.has_indoor_fireplace,
        amenities.has_iron,
        amenities.has_keurig_coffee_machine,
        amenities.has_keypad,
        amenities.has_kitchen,
        amenities.has_lake_access,
        amenities.has_laundromat_nearby,
        amenities.has_lock_on_bedroom_door,
        amenities.has_lockbox,
        amenities.has_long_term_stays_allowed,
        amenities.has_luggage_dropoff_allowed,
        amenities.has_microwave,
        amenities.has_outdoor_dining_area,
        amenities.has_outdoor_furniture,
        amenities.has_oven,
        amenities.has_pack_n_play_travel_crib,
        amenities.has_paid_parking_off_premises,
        amenities.has_paid_parking_on_premises,
        amenities.has_patio_or_balcony,
        amenities.has_portable_fans,
        amenities.has_private_entrance,
        amenities.has_refrigerator,
        amenities.has_room_darkening_shades,
        amenities.has_security_cameras_on_property,
        amenities.has_shampoo,
        amenities.has_shower_gel,
        amenities.has_smoke_alarm,
        amenities.has_sound_system,
        amenities.has_stove,
        amenities.has_toaster,
        amenities.has_tv,
        amenities.has_tv_with_standard_cable,
        amenities.has_washer,
        amenities.has_wifi,
        amenities.has_wine_glasses
    FROM
        base_calendar calendar
        INNER JOIN base_listing listing ON listing.listing_id = calendar.listing_id
        LEFT JOIN listing_availability availability ON availability.listing_id = calendar.listing_id
            AND availability.date = calendar.date
        LEFT JOIN amenities_versioned_wide amenities ON amenities.listing_id = calendar.listing_id
            AND calendar.date >= amenities.valid_from 
            AND calendar.date < amenities.valid_to
)

SELECT 
    *
FROM
    combined
