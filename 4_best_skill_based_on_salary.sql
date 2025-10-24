/* What are the top skill based on salary?
-look at the avarage salary associated with each skill for data analyst positions
-focuses on roles with specified salaries, regardless of location
-it reveals how different skills impact salary levels for Data Analytics and helps identify
the most financially rewarding skills to acquire or improve*/

SELECT
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL
  --  job_work_from_home = True
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT 25

/*Top earners: Solidity, Couchbase, Golang, and AI/ML tools (PyTorch, TensorFlow, Hugging Face) dominate high salaries, with SVN as an outlier.

High-demand fields: AI/ML, DevOps (Terraform, Ansible, Kafka), and Blockchain offer the best pay and growth potential.

Career focus: Combining Cloud + DevOps + AI skills yields top earning potential and long-term stability.*/

