/* Find the top 10 companies for posting jobs
They must have >3000 postngs 
limit this to only US jobs
*/
EXPLAIN
select cd.name as company_name, count(j.*) as posting_count
from job_postings_fact j 
left join company_dim cd using (company_id)
where j.job_country = 'United States'
group by cd.name
having posting_count > 3000
order by posting_count desc;

EXPLAIN ANALYZE
select cd.name as company_name, count(j.*) as posting_count
from job_postings_fact j 
left join company_dim cd using (company_id)
where j.job_country = 'United States'
group by cd.name
having posting_count > 3000
order by posting_count desc;