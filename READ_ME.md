# Introduction 
dive into the data market! Focusing on data analyst role, this project explores 💰 top paying jobs, 🔥in demand skills, and 📈 where high demand meets high salary in data analytics.

🔎SQL queries? check them out here: [project_sql_folder](/project_sql/).

# Background
Driven by quest to navigate the data analyst job market more effectively,
this project was born from a desire to pinpoint top-paid and in-demand skills, streamlining others work to find optimal jobs.
Data hails from [SQL Course](https://lukebarousse.com/sql). it is packed with insights on job titles, salaries, locations, and essential skills.
### The questions I wanted to answer through my SQL queries were
1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analyst?
4. Which skills are associatesd with higher salaries?
5. What are the most optimal skills to learn?

# Tool I Used
For my deep dive into the data analyst job market, I harnessed the power of several key tools:
- **SQL:** The backbone of my analysis, allowing me to query the database and unheart critical insights.
-**PostgreSQL:** The chosen database management system, ideal for handling the job postings data.
- **Visual Studio Code:** My go-to for database management and executing SQL queries.
- **Git and GitHub:** essential for version control and sharing my SQL scripts anfd analysis, ensuring collaboration and project tracking.

# The Analysis
Each query for this project aimed to investigating specific aspect of the data analyst job market. Here is how I approach each question:
### 1. Top Paying Data Analyst Jobs
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities within the field.


```sql
SELECT 
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM 
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;
```
Here is the breakdown of the top data analyst jobs in 2023.

- **Wide Salary Range:** top 10 paying data analyst roles span from $184,000 to $650,000, indicating significant salary potential in the field.

- **Diverse Employers:** Companies like SmartAsset, Meta, and AT&T are among those offering high salaries, showing a broad interest across different industries.

- **Job Title Variety:** There is a high diversity in job titles, from Data Analyst to Director of Analyst, reflecting varied roles and specialization within data analytics
![Top paying roles](image.png)

*Bar graph visualizing the salary for the top 10 salaries for data analytics; ChatGPT generate this graph from my SQL query results*
### 2. Top Paying Job Skills
To understand what skills are required for the top-paying jobs, I joined job postings with the skill data, providing insights into what employers value for high-compensation roles.

```sql
WITH top_paying_jobs AS (
     SELECT 
        job_id,
        job_title,
        salary_year_avg,
        job_posted_date,
        name AS company_name
    FROM 
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_location = 'Anywhere' AND
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY 
    salary_year_avg DESC
```
Here's the breakdown of the most demanded skills for the top 10 highest paying data analyst jobs in 2023:
- **SQL** is leading with bold count of 8
- **Phyton** follows closely with a bold count of 7
- **Tableau** is also highly sought after, with a bold count of 6.
- Other skills like **R**, **Snowflake**, **Pandas**, and **Exel** show varying degrees of demand.

### 3. Most In Demand Skills
This query helped identify the skills most frequently request in job postings, directing focus to areas with high demand.

```sql
WITH remote_job_skills AS (
    SELECT 
        skill_id,
        COUNT(*) AS skill_count
    FROM 
        skills_job_dim AS skills_to_job
    INNER JOIN 
        job_postings_fact AS job_postings ON job_postings.job_id = skills_to_job.job_id
    WHERE 
        job_postings.job_work_from_home = True AND 
        job_postings.job_title_short = 'Data Analyst'
    GROUP BY 
        skill_id
   )

SELECT 
    skills.skill_id, skills AS skill_name, skill_count
FROM 
    remote_job_skills
INNER JOIN 
    skills_dim AS skills ON skills.skill_id = remote_job_skills.skill_id
ORDER BY  
    skill_count DESC
LIMIT 5
```
Here's the breakdown of the most demanded skills for data analyst in 2023
- **SQL** and **Exel** remain fundamental, emphasizing the need for strong fundational skills in data processing and spreadsheet manipulation
- **programming** and **Visualization Tool** like **Phyton**, **Tableau**, and **Power BI** are essential, pointing towards the increasing importance of technical skills in data storytelling and decision support.

| Skill    | Demand Count |
|-----------|--------------|
| SQL       | 7291         |
| Excel     | 4611         |
| Python    | 4330         |
| Tableau   | 3745         |
| Power BI  | 2609         |

*Table of the demand for the top 5 skills in data analyst job postings*
### 4. Best Skills Based on Salary
Exploring the average salaries associated with different level of skills revealed which skills are the highest paying.



Here's a breakdown of the results for top paying skills for Data Analyst:
- **High Demand for Big Data & ML Skills:** top salaries are commanded by analyst skilled in big data technologies (PySpark, Couchbase), machine learning tools (DataRobot, Jupiter) and Phyton libraries(Pandas, NumPy), reflecting the industry's high valuation of data processing and predictive modelling capabilities.
- **Software Developement & Deployment Proficiency:** Knowledge in development and deployment tools(GitLab,Kubernetes,Airflow) indicates a lucrative crossover between data analysis and engineering, with a premium on skills that facilitate automation and efficient data pipeline management.
- **Cloud Computing Expertise:** Familiarity with cloud and data engineering tools(Elasticsearch,Databricks,GCP) underscores the growing importance of cloud-based analytics environment, suggesting that cloud proficiency significantly boosts earning potential in data analytics.

| Skill           | Average Salary ($) |
|-----------------|--------------------|
| pyspark         | 208,172            |
| bitbucket       | 189,155            |
| couchbase       | 160,515            |
| watson          | 160,515            |
| datarobot       | 150,486            |
| gitlab          | 154,500            |
| swift           | 153,750            |
| jupyter         | 152,777            |
| pandas          | 151,821            |
| elasticsearch   | 145,000            |


*Table of the average salary for the top 10 paying skills for data analysts*

### 5. Most Optimal Skills
Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development

```sql
WITH skills_demand AS(

    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home = True
    GROUP BY
        skills_dim.skill_id
), average_salary AS (
    SELECT
        skills_job_dim.skill_id,
        ROUND(AVG(salary_year_avg), 0) AS avg_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL
        AND job_work_from_home = True
    GROUP BY
        skills_job_dim.skill_id
)

SELECT 
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
FROM    skills_demand
INNER JOIN average_salary ON skills_demand.skill_id = average_salary.skill_id
WHERE
    demand_count > 10
ORDER BY
    demand_count DESC,
    avg_salary DESC
LIMIT 25

```

| Skill ID | Skill       | Demand Count | Average Salary ($) |
|-----------|-------------|---------------|--------------------|
| 8         | Go          | 27            | 115,320            |
| 234       | Confluence  | 11            | 114,210            |
| 97        | Hadoop      | 22            | 113,193            |
| 80        | Snowflake   | 37            | 112,948            |
| 74        | Azure       | 34            | 111,225            |
| 77        | BigQuery    | 13            | 109,654            |
| 76        | AWS         | 32            | 108,317            |
| 4         | Java        | 17            | 106,906            |
| 194       | SSIS        | 12            | 106,683            |
| 233       | Jira        | 20            | 104,918            |

*Table of the most optimal skills for data analyst sorted by salary*

Here's a breakdown of the most optimal skills for Data Analysts:
- **High Demand Programming Language:** Phyton and R stand out for their high demand, with demand that counts of 236 and 148 respectively. Despite their demand, their average salaries are around $101,397 for Phyton and $100,499 for R, indicating that proficiency in these language is highly valued but also widely avaible.
- **Cloud Tools and Technologies:** Skills in specialized technologies such as Snowflake,Azure,AWS, and Bigquery show significant demand with relatively high average salaries, pointing towards the growing importance of cloud platforms and big data technologies in data analysis.
- **Business Intelligence and Visualization Tools:** Tableau and Lookers with demand counts of 230 and 49 respectively, and avarage salaries around $99,288 and $103,795, highlights the critical role of data visualization and business intelligence in deriving actionable insights from data.
- **Database Technologies:** The demand for skills in traditional an NoSQL database(Oracle,SQL Server,NoSQL) with average salaries ranging from $97,786 to $104,534, reflects the enduring need for data storage, retrieval, and management expertise.

# What I Learned
Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:

- **🧩Complex Query Crafting:** Mastered the art of advanced SQL, merging tables like a pro and wielding WITH clauses for ninja-level temp table maneuvers.

- **📊Data Aggregation:** got cozy with GROUP BY and turned aggregate functiond like COUNT() and AVG() into my data-summarizing sidekicks.

- **💡Analytical Wizardry:** Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SQL queries.

# Conclusion

### Insights
1. **Top Paying Data Analyst Jobs:** The highest-paying jobs for data analyst that allow remote work offer a wide range of salaries, the highest at $650,000!
2. **Skills for Top-Paying Jobs:** HIgh-paying data analyst jobs require advanced proficiency in SQL, suggesting it is a critical skill for earning a top salary.

3. **Most In-Demand Skills:** SQL is also the most demanded skill in data analyst job market, thus making it essential for job seekers.

4. **Skills with Higher Salaries:** Specialized skills, such as SVN and Solidity, are associated with the highest average salary, indicating a premium niche expertise.

5. **Optimal Skills for Job Market Value:** SQL leads in demand and offers for a high average salary, positioning it as one of the most optimal skills for data analysts to learn to maximize their market value.


### Closing Thoughts
This project enhanced my SQL skills and provided valuable insights into data analyst job market. The findings from analysis serve as a guide to prioritizing skill developement and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning anf adaptation to emerging trends in the field of data analytics.

