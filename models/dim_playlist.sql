{{ config(materialized='table', tags=['star_schema']) }}

select
    playlist_id,
    playlist_name
from {{ source('music_source', 'PLAYLIST') }}