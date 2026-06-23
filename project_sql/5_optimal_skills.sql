WITH top_demanded_skills AS (
SELECT 
    skills_dim.skill_id, 
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM 
    job_postings_fact
INNER JOIN skills_job_dim
ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst' AND 
    salary_year_avg IS NOT NULL AND
    job_work_from_home = true
GROUP BY 
    skills_dim.skill_id
),top_paying_skills AS (
SELECT 
    skills_dim.skill_id, 
    skills_dim.skills,
    ROUND(AVG(salary_year_avg),0) AS avg_salary
FROM 
    job_postings_fact
INNER JOIN skills_job_dim
ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst' AND 
    salary_year_avg IS NOT NULL AND
    job_work_from_home = true
GROUP BY 
    skills_dim.skill_id
)

SELECT 
   top_demanded_skills.skill_id,
   top_demanded_skills.skills,
   demand_count,
   avg_salary
FROM
    top_demanded_skills
INNER JOIN top_paying_skills
ON top_demanded_skills.skill_id = top_paying_skills.skill_id
WHERE
    demand_count > 10
ORDER BY
    --demand_count DESC,
    avg_salary DESC
LIMIT 25