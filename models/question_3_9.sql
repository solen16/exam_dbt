{{ config(materialized='view', tags=['exam_questions']) }}

select ft.track_name
from {{ ref('fact_track') }} ft
join {{ ref('dim_genre') }} dg on ft.genre_id = dg.genre_id
join {{ ref('dim_album') }} da on ft.album_id = da.album_id
join {{ ref('dim_artist') }} dart on da.artist_id = dart.artist_id
where dg.genre_name = 'Rock'
and dart.country = 'France'