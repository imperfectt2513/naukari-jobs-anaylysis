/* - - Q1 — Top 10 Hiring Industries */

select top 10 industry,count(*) AS totaljobs 
from [naukri_com-job_sample]
group by industry
order by totaljobs desc;

/* - - Q2 — Top 10 Cities by Job Opportunities */

select Top 10  (joblocation_address) AS cities,count(*) AS jobopportunity
from [naukri_com-job_sample]
where joblocation_address is not null
group by joblocation_address
order by jobopportunity desc;

/* - - Q3 — Fresher vs Experienced Jobs Split */

SELECT 
    CASE 
        WHEN experience LIKE '0%' THEN 'Fresher'
        ELSE 'Experienced'
    END AS candidate_type,
    COUNT(*) AS total_jobs
FROM [naukri_com-job_sample]
WHERE experience IS NOT NULL
GROUP BY 
    CASE 
        WHEN experience LIKE '0%' THEN 'Fresher'
        ELSE 'Experienced'
    END
ORDER BY total_jobs DESC;

/* - - Q4 — Top 10 Most In-Demand Job Titles */


select top 10 (jobtitle) AS JobTitle , count (*) AS jobs
from [naukri_com-job_sample]
where jobtitle is not null
group by JobTitle 
 order by jobs desc;

 /* - - Q5 — Top In-Demand Functional Areas */

select skills, count(*) AS nooftimes_skillasked
from [naukri_com-job_sample]
where skills is not null 
group by skills 
order by nooftimes_skillasked desc;