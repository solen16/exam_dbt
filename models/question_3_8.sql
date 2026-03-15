{{ config(materialized='view', tags=['exam_questions']) }}

select distinct dp.playlist_name
from {{ ref('fact_track') }} ft
join {{ ref('fact_playlist_track') }} fpt on ft.track_id = fpt.track_id
join {{ ref('dim_playlist') }} dp on fpt.playlist_id = dp.playlist_id
where ft.milliseconds > 240000