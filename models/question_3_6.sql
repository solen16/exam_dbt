{{ config(materialized='view', tags=['exam_questions']) }}

select
    da.artist_id,
    dart.artist_name,
    count(ft.track_id) as nb_tracks
from {{ ref('fact_track') }} ft
join {{ ref('dim_album') }} da on ft.album_id = da.album_id
join {{ ref('dim_artist') }} dart on dart.artist_id = da.artist_id
group by da.artist_id, dart.artist_name
order by nb_tracks desc