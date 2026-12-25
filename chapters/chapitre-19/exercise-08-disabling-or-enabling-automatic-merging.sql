/*
============================================================
Chapter 19: Disabling or Enabling Automatic Merging
Exercise 08: Disabling or Enabling Automatic Merging
============================================================
Objective:
You wish to disable the automatic merging of CFPs so that you can observe the automatic merging process in further detail.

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
DBCC TRACEON (9851, -1); -- disables automatic merging of CFPs
DBCC TRACEOFF (9851, -1);  -- enables automatic merging of CFPs

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Disabling or Enabling Automatic Merging
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
