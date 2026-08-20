CREATE TABLE hr_employee (
employee_id INT PRIMARY KEY,
department VARCHAR(50),
job_role VARCHAR(50),
gender VARCHAR(10),
age INT,
salary INT,
experience INT,
education VARCHAR(30),
attrition VARCHAR(5),
satisfaction INT
);

-- Total Employees
SELECT COUNT(*) AS total_employees FROM hr_employee;

-- Average Salary
SELECT ROUND(AVG(salary),2) AS avg_salary FROM hr_employee;

-- Attrition Rate
SELECT ROUND(100.0*SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attrition_rate
FROM hr_employee;

-- Department-wise Employee Count
SELECT department,COUNT(*) total_employees
FROM hr_employee
GROUP BY department
ORDER BY total_employees DESC;

-- Gender Distribution
SELECT gender,COUNT(*) total
FROM hr_employee
GROUP BY gender;

-- Average Salary by Department
SELECT department,ROUND(AVG(salary),2) avg_salary
FROM hr_employee
GROUP BY department
ORDER BY avg_salary DESC;

-- Job Role Wise Attrition
SELECT job_role,
SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END) attrition_count
FROM hr_employee
GROUP BY job_role
ORDER BY attrition_count DESC;
