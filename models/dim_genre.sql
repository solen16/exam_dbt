{{ config(materialized='table', tags=['star_schema']) }}

select
    genre_id,
    genre_name
from {{ source('music_source', 'GENRE') }}