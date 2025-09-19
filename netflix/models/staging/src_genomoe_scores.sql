select 
 movieId as movie_id,
 tagId as tag_id,
 relevance
from {{source ('movieslens', 'raw_genome_scores')}}