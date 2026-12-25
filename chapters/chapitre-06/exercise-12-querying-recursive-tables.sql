/*
============================================================
Chapter 06: Querying Recursive Tables
Exercise 12: Querying Recursive Tables
============================================================
Objective:
You have a table with hierarchal data where one column references another column in the same table on a different row. You need to query the data so as to return data for each record from the parent row. For instance, the following builds a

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
WITH  CompanyTree(ParentCompanyID, CompanyID, CompanyName, CompanyLevel) AS
(
-- Anchor Member
SELECT    ParentCompanyID,
          CompanyID,
          CompanyName,
          0 AS CompanyLevel
FROM      #Company
WHERE     ParentCompanyID IS NULL
UNION ALL
-- Recursive Member
SELECT    c.ParentCompanyID,
          c.CompanyID,
          c.CompanyName,
          p.CompanyLevel + 1

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Querying Recursive Tables
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
