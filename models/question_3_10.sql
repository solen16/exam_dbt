{{ config(materialized='view', tags=['exam_questions']) }}

select
    dg.genre_name,
    avg(ft.bytes) as avg_size
from {{ ref('fact_track') }} ft
join {{ ref('dim_genre') }} dg on ft.genre_id = dg.genre_id
group by dg.genre_name