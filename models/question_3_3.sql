{{ config(materialized='view', tags=['exam_questions']) }}

select
    ft.track_name,
    ft.composer
from {{ ref('fact_track') }} ft
join {{ ref('dim_genre') }}  dg on ft.genre_id = dg.genre_id
where dg.genre_name in ('Rock', 'Jazz')