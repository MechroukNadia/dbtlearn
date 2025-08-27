with reviews_with_listing AS ( 
    select * from {{ ref('dim_listings_cleansed') }} lc
    inner join {{ ref('fct_reviews') }} rv 
    on rv.listing_id = lc.listing_id
)

select *
from reviews_with_listing 
where created_at >= review_date
