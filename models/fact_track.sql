{{ config(materialized='table', tags=['star_schema']) }}

select
    track_id,
    track_name,
    media_type_id,
    genre_id,
    album_id,
    composer,
    milliseconds,
    bytes,
    unit_price
from {{ source('music_source', 'TRACK') }}