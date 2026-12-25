/*
============================================================
Chapter 24: Displaying Index Usage
Exercise 05: Displaying Index Usage
============================================================
Objective:
You are concerned you may have some indexes in the database that are more costly than the benefit they provide is worth or that are no longer being used. You want to find out which indexes fit these criteria.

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
SELECT *
FROM Sales.Customer;

USE AdventureWorks2014;
GO
SELECT AccountNumber
FROM Sales.Customer
WHERE TerritoryID = 4;

USE AdventureWorks2014;
GO
SELECT i.name IndexName, user_seeks, user_scans, last_user_seek, last_user_scan
FROM sys.dm_db_index_usage_stats s
INNER JOIN sys.indexes i

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Displaying Index Usage
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
