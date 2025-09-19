-- macros/pivot_amenities.sql
{% macro pivot_amenities(amenities_relation) %}
    {% set amenities = [] %}

    {% if execute %}
        {% set amenities_query %}
            select distinct lower(amenity_name) as amenity_name
            from {{ ref(amenities_relation) }}
        {% endset %}

        {% set amenities = run_query(amenities_query).columns[0].values() %}
    {% endif %}

    {% for amenity in amenities %}
        {% set safe_name = amenity
            | lower
            | replace(" ", "_")
            | replace("-", "_")
            | replace("/", "_")
            | replace(":", "_")
            | replace("’", "")
            | replace(",", "")
        %}

        , max(case when lower(amenity_name) = '{{ amenity }}' then true else false end)
            as has_{{ safe_name }}
    {% endfor %}
{% endmacro %}
