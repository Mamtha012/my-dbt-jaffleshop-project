select
 userId as user_id,
 movieId as movie_id ,
 tag STRING,
 TO_TIMESTAMP_LTZ(timestamp) AS tag_timestamp
 from {{source ('movieslens','raw_tags')}}