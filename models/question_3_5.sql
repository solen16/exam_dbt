{{ config(materialized='view', tags=['exam_questions']) }}

select
    da.artist_id,
    dart.artist_name,
    count(*) as nb_albums
from {{ ref('dim_album') }} da
join {{ ref('dim_artist') }} dart on dart.artist_id = da.artist_id
group by da.artist_id, dart.artist_name
order by nb_albums desc