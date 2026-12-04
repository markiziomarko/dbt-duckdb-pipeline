SELECT
job_location,
count (*) as postings
FROM {{ ref('job_postings')}} 
GROUP BY job_location
ORDER BY postings desc
LIMIT 10 