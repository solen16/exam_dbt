{{ config(materialized='table', tags=['star_schema']) }}

select
    media_type_id,
    media_type_name
from {{ source('music_source', 'MEDIA_TYPE') }}