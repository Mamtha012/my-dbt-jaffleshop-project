select 
userId as user_id,
movieId as movie_id,
rating,
TO_TIMESTAMP_LTZ(timestamp) as rating_timestamp
from {{source ('movieslens', 'raw_ratings')}}

