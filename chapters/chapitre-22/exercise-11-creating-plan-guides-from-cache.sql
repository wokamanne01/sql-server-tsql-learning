/*
============================================================
Chapter 22: Creating Plan Guides from Cache
Exercise 11: Creating Plan Guides from Cache
============================================================
Objective:
You are planning the migration of a database to a new server. You want to ensure that a particular query continues to perform the same on the new server as it does the current server.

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
USE AdventureWorks2014;
GO
SELECT
p.Title,
p.FirstName,
p.MiddleName,
p.LastName
FROM HumanResources.Employee e
INNER JOIN Person.Person p
ON p.BusinessEntityID = e.BusinessEntityID
WHERE Title = 'Ms.';
GO

USE AdventureWorks2014;
GO
SELECT plan_handle
FROM sys.dm_exec_query_stats qs
CROSS APPLY sys.dm_exec_sql_text(plan_handle) t
WHERE t.text LIKE 'SELECT%p.Title%'
AND t.text LIKE '%Ms%';

EXEC sp_create_plan_guide_from_handle 'PlanGuide_EmployeeContact',
@plan_handle = 0x06000600AEC426269009DAFC02000000010000000000000000000000000000000000000000
00000000000000,
@statement_start_offset = NULL;

USE AdventureWorks2014;
GO
SELECT name, query_text, hints
FROM sys.plan_guides;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating Plan Guides from Cache
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
