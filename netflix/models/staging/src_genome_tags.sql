select
tagId as tag_id,
tag 
from {{source ('movieslens','raw_genome_tags')}}