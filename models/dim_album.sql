{{ config(materialized='table', tags=['star_schema']) }}

select
    album_id,
    title,
    artist_id,
    prod_year,
    cd_year
from {{ source('music_source', 'ALBUM') }}