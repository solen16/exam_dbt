{{ config(materialized='view', tags=['exam_questions']) }}

select
    dg.genre_name,
    count(*) as total_tracks
from {{ ref('fact_track') }} ft
join {{ ref('dim_album') }} da on ft.album_id = da.album_id
join {{ ref('dim_genre') }} dg on ft.genre_id = dg.genre_id
where da.prod_year between 2000 and 2009
group by dg.genre_name
order by total_tracks desc
limit 1