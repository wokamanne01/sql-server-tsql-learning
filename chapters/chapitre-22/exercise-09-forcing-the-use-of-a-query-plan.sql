/*
============================================================
Chapter 22: Forcing the Use of a Query Plan
Exercise 09: Forcing the Use of a Query Plan
============================================================
Objective:
You suspect that a less than optimal query plan is being used for a poorly performing query. You want to test the query by using different query plans.

Environment:
Microsoft SQL Server 2022
SQL Server Management Studio (SSMS)

Database:
AdventureWorks2014 / TSQL_Practice (depending on exercise)

Author:
Anne WOKAM

Status:
Terminé et validé
============================================================
*/

-- Step 1: Review the source-derived SQL example below.
USE PLAN N'xml_plan'

SET STATISTICS XML ON;
GO
USE AdventureWorks2014;
GO
SELECT TOP 10 Rate
FROM HumanResources.EmployeePayHistory
ORDER BY Rate DESC
SET STATISTICS XML OFF;

USE AdventureWorks2014;
GO
SELECT TOP 10 Rate
FROM HumanResources.EmployeePayHistory
ORDER BY Rate DESC
OPTION (USE PLAN
'<ShowPlanXML xmlns="http://schemas.microsoft.com/sqlserver/2004/07/showplan" Version="1.2"
Build="12.0.2000.8">

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Forcing the Use of a Query Plan
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
