SELECT  
    date_trunc ('month', search_date) as month,
    search_term as role,
    count(*) as postings
FROM {{ ref('job_postings') }}
GROUP BY month, role
ORDER BY month, role