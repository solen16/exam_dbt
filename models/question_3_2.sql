{{ config(materialized='view', tags=['exam_questions']) }}

select
    fatr.track_name,
    dial.prod_year
from {{ ref('fact_track') }} fatr
join {{ ref('dim_album') }} dial
    on fatr.album_id = dial.album_id
where dial.prod_year in (2000, 2002)