
CREATE DATABASE HR_Analytics_DB;
GO

USE HR_Analytics_DB;
GO


USE HR_Analytics_DB;
GO

SELECT COUNT(*) AS TotalEmployees
FROM dbo.HR_Attrition_Raw;

SELECT TOP 10 *
FROM dbo.HR_Attrition_Raw;
GO


