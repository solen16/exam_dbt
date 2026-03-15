{{ config(materialized='table', tags=['star_schema']) }}

select
    playlist_id,
    track_id
from {{ source('music_source','PLAYLIST_TRACK') }}