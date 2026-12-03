USE HR_Analytics_DB;
GO

CREATE TABLE dbo.HR_Attrition_Clean
(
    EmployeeNumber INT PRIMARY KEY,
    Age INT,
    Attrition VARCHAR(10),
    BusinessTravel VARCHAR(50),
    Department VARCHAR(100),
    DistanceFromHome INT,
    EducationField VARCHAR(100),
    Gender VARCHAR(20),
    JobRole VARCHAR(100),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(30),
    MonthlyIncome INT,
    OverTime VARCHAR(10),
    TotalWorkingYears INT,
    YearsAtCompany INT,
    WorkLifeBalance INT
);
GO


USE HR_Analytics_DB;
GO

TRUNCATE TABLE dbo.HR_Attrition_Clean;
GO

INSERT INTO dbo.HR_Attrition_Clean
(
    EmployeeNumber,
    Age,
    Attrition,
    BusinessTravel,
    Department,
    DistanceFromHome,
    EducationField,
    Gender,
    JobRole,
    JobSatisfaction,
    MaritalStatus,
    MonthlyIncome,
    OverTime,
    TotalWorkingYears,
    YearsAtCompany,
    WorkLifeBalance
)
SELECT
    EmployeeNumber,
    Age,
    LTRIM(RTRIM(Attrition)),
    LTRIM(RTRIM(BusinessTravel)),
    LTRIM(RTRIM(Department)),
    DistanceFromHome,
    LTRIM(RTRIM(EducationField)),
    LTRIM(RTRIM(Gender)),
    LTRIM(RTRIM(JobRole)),
    JobSatisfaction,
    LTRIM(RTRIM(MaritalStatus)),
    MonthlyIncome,
    LTRIM(RTRIM(OverTime)),
    TotalWorkingYears,
    YearsAtCompany,
    WorkLifeBalance
FROM dbo.HR_Attrition_Raw
WHERE EmployeeNumber IS NOT NULL;
GO


SELECT COUNT(*) AS CleanEmployeeCount
FROM dbo.HR_Attrition_Clean;

SELECT TOP 10 *
FROM dbo.HR_Attrition_Clean;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT EmployeeNumber) AS UniqueEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS EmployeesLeft,
    SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END)
        AS EmployeesStayed
FROM dbo.HR_Attrition_Clean;
GO



SELECT
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS MissingAge,
    SUM(CASE WHEN Attrition IS NULL THEN 1 ELSE 0 END) AS MissingAttrition,
    SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS MissingDepartment,
    SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 ELSE 0 END) AS MissingIncome
FROM dbo.HR_Attrition_Clean;

SELECT
    EmployeeNumber,
    COUNT(*) AS DuplicateCount
FROM dbo.HR_Attrition_Clean
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;
GO