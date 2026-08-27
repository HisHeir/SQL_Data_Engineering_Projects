select *
from job_postings_fact j
left join company_dim c
using (company_id)
limit 10;

select job_id, job_title_short, 
name as company_name, job_location
from job_postings_fact j
left join company_dim c
using (company_id)
limit 10;