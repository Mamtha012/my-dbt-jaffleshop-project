with raw_movies as (
    SELECT *
    from {{ source('movieslens', 'raw_movies') }}
)
select 
movieId as movie_id,
title,
genres
from raw_movies