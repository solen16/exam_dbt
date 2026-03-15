{{ config(materialized='view', tags=['exam_questions']) }}

select title
from {{ ref('dim_album') }}
where cd_year > 1