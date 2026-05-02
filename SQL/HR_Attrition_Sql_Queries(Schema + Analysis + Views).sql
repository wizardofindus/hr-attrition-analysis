CREATE DATABASE hr_analytics;
USE hr_analytics;


CREATE TABLE employees (
    age INT,
    attrition VARCHAR(10),
    businesstravel VARCHAR(50),
    dailyrate INT,
    department VARCHAR(50),
    distancefromhome int,
    education INT,
    educationfield VARCHAR(50),
    employeenumber INT,
    environmentsatisfaction INT,
    gender VARCHAR(10),
    hourlyrate INT,
    jobinvolvement INT,
    joblevel INT,
    job_role VARCHAR(50),
    jobsatisfaction INT,
    maritalstatus VARCHAR(50),
    monthlyincome INT,
    monthlyrate INT,
    numcompaniesworked INT,
    overtime VARCHAR(10),
    percentsalaryhike INT,
    performancerating INT,
    relationshipsatisfaction INT,
    stockoptionlevel INT,
    totalworkingyears INT,
    trainingtimeslastyear INT,
    worklifebalance INT,
    yearsatcompany INT,
    yearsincurrentrole INT,
    yearssincelastpromotion INT,
    yearswithcurrmanager INT,
    attrition_flag INT,
    salary_level VARCHAR(50),
    tenure_group VARCHAR(50),
    age_group VARCHAR(50)
);

drop table employees;

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/USER/cleaned_hr_data.csv'
INTO TABLE employees
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from employees;

#Core KPIs

-- Attrition rate
SELECT ROUND(AVG(attrition_flag)*100,2) AS attrition_rate FROM employees;

-- Total employees
SELECT COUNT(*) FROM employees;

-- Avg salary
SELECT AVG(monthlyincome) FROM employees;

#Business Analysis:

-- Department wise attrition
SELECT department,
       ROUND(AVG(attrition_flag)*100,2) AS attrition_rate
FROM employees
GROUP BY department
ORDER BY attrition_rate DESC;

#Insight: Sales department has highest attrition followed by HR

-- Job role wise attrition
SELECT job_role,
       ROUND(AVG(attrition_flag)*100,2) AS attrition_rate
FROM employees
GROUP BY job_role
ORDER BY attrition_rate DESC;

# Salarywise Attrition Analysis:

SELECT 
    CASE 
        WHEN monthlyincome < 3000 THEN 'Low'
        WHEN monthlyincome < 7000 THEN 'Medium'
        ELSE 'High'
    END AS salary_group,
    ROUND(AVG(attrition_flag)*100,2) AS attrition_rate
FROM employees
GROUP BY salary_group order by attrition_rate desc;

# Insight: Employees with lower salaries show higher attrition

# Tenure wise Attrition Analysis:

SELECT yearsatcompany,tenure_group,
       ROUND(AVG(attrition_flag)*100,2) AS attrition_rate
FROM employees
GROUP BY yearsatcompany,tenure_group
ORDER BY yearsatcompany;

# Insights: Attrition rate is obeserved to be lower as tenure of employees increases.

#Advanced SQL:

#Ranking Job roles and department on the basis of attrition rate:

SELECT *
FROM (
    SELECT department, job_role,
           ROUND(AVG(attrition_flag)*100,2) AS attrition_rate,
           RANK() OVER (ORDER BY AVG(attrition_flag) DESC) AS rnk
    FROM employees
    GROUP BY department, job_role
) t
WHERE rnk <= 5;

# Creating view for tableau:

CREATE VIEW hr_dashboard AS
SELECT 
    age,
    gender,
    department,
    job_role,
    monthlyincome,
    salary_level,
    yearsatcompany,
    tenure_group,
    jobsatisfaction,
    worklifebalance,
    attrition_flag,
    age_group
    
FROM employees;

select * from hr_dashboard;