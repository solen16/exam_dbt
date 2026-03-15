{{ config(materialized='view', tags=['exam_questions']) }}

select distinct dp.playlist_name
from {{ ref('fact_track') }} ft
join {{ ref('dim_album') }} da on ft.album_id = da.album_id
join {{ ref('dim_artist') }} dart on da.artist_id = dart.artist_id
join {{ ref('fact_playlist_track') }} pt on ft.track_id = pt.track_id
join {{ ref('dim_playlist') }} dp on pt.playlist_id = dp.playlist_id
where dart.birth_year < 1990