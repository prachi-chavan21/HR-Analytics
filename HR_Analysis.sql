--1. Overall Headcount Analysis
SELECT COUNT(*) AS total_employees
FROM hr_employee;

--2.Attrition Rate Analysis
SELECT
    COUNT(*) AS total_employees,

    SUM(
        CASE
            WHEN "Attrition" = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN "Attrition" = 'Yes' THEN 1.0
                ELSE 0
            END
        ) * 100 / COUNT(*), 2
    ) AS attrition_rate

FROM hr_employee;

--3.Department-wise Attrition Analysis
SELECT
    "Department",
    COUNT(*) AS total_employees,
    SUM(
        CASE
            WHEN "Attrition" = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left
FROM hr_employee
GROUP BY "Department"
ORDER BY employees_left DESC;

--4. Gender-wise Employee Analysis
SELECT
    "Gender",
    COUNT(*) AS total_employees,
    SUM(
        CASE
            WHEN "Attrition" = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left
FROM hr_employee
GROUP BY "Gender"
ORDER BY total_employees DESC;

--5.Age Group Analysis
SELECT
    CASE
        WHEN "Age" < 25 THEN 'Under 25'
        WHEN "Age" BETWEEN 25 AND 34 THEN '25-34'
        WHEN "Age" BETWEEN 35 AND 44 THEN '35-44'
        WHEN "Age" BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS age_group,

    COUNT(*) AS total_employees,

    SUM(
        CASE
            WHEN "Attrition" = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left

FROM hr_employee
GROUP BY age_group
ORDER BY MIN("Age");

--6.Salary Analysis
SELECT
    CASE
        WHEN "MonthlyIncome" < 3000 THEN 'Low Salary'
        WHEN "MonthlyIncome" BETWEEN 3000 AND 6000 THEN 'Medium Salary'
        WHEN "MonthlyIncome" BETWEEN 6001 AND 10000 THEN 'High Salary'
        ELSE 'Very High Salary'
    END AS salary_group,

    COUNT(*) AS total_employees,

    ROUND(AVG("MonthlyIncome"), 2) AS average_salary,

    SUM(
        CASE
            WHEN "Attrition" = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left

FROM hr_employee
GROUP BY salary_group
ORDER BY MIN("MonthlyIncome");

--7. Job Satisfaction Analysis

SELECT
    "JobSatisfaction" AS satisfaction_level,

    COUNT(*) AS total_employees,

    SUM(
        CASE
            WHEN "Attrition" = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1.0 ELSE 0 END)
        * 100 / COUNT(*), 2
    ) AS attrition_rate

FROM hr_employee
GROUP BY "JobSatisfaction"
ORDER BY satisfaction_level;


--8. Overtime Analysis
SELECT
    "OverTime",
    COUNT(*) AS total_employees,

    SUM(
        CASE
            WHEN "Attrition" = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1.0 ELSE 0 END)
        * 100 / COUNT(*), 2
    ) AS attrition_rate

FROM hr_employee
GROUP BY "OverTime"
ORDER BY "OverTime";


--9. Job Role Analysis
SELECT
    "JobRole",

    COUNT(*) AS total_employees,

    SUM(
        CASE
            WHEN "Attrition" = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1.0 ELSE 0 END)
        * 100 / COUNT(*), 2
    ) AS attrition_rate

FROM hr_employee
GROUP BY "JobRole"
ORDER BY attrition_rate DESC;


--10. Employee Retention Analysis
SELECT
    CASE
        WHEN "YearsAtCompany" <= 2 THEN '0-2 Years'
        WHEN "YearsAtCompany" BETWEEN 3 AND 5 THEN '3-5 Years'
        WHEN "YearsAtCompany" BETWEEN 6 AND 10 THEN '6-10 Years'
        ELSE '10+ Years'
    END AS experience_group,

    COUNT(*) AS total_employees,

    SUM(
        CASE
            WHEN "Attrition" = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    SUM(
        CASE
            WHEN "Attrition" = 'No' THEN 1
            ELSE 0
        END
    ) AS employees_retained,

    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1.0 ELSE 0 END)
        * 100 / COUNT(*), 2
    ) AS attrition_rate

FROM hr_employee
GROUP BY experience_group
ORDER BY MIN("YearsAtCompany");


