{{ config(materialized='view', tags=['exam_questions']) }}

select
    da.title,
    sum(ft.milliseconds) as total_duration
from {{ ref('fact_track') }} ft
join {{ ref('dim_album') }} da on ft.album_id = da.album_id
group by da.title
order by total_duration desc
limit 10