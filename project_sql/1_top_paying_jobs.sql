/*
Question: What are the top-paying data analyst jobs?
- Identify the top 10 highest-paying Data Analyst roles that are available remotely
- Focuses on job postings with specified salaries (remove nulls)
- Include company names of top 10 roles
*/

select 
    job_id,
    job_title,
    job_location,
    company_dim.name as company_name,
    salary_year_avg

from 
    job_postings_fact
inner join company_dim on job_postings_fact.company_id = company_dim.company_id
where
    job_title_short = 'Data Analyst'
    and job_location = 'Anywhere'
    and salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;