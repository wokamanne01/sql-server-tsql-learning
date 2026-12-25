/*
============================================================
Chapter 26: Adding Data to a Specific Filegroup
Exercise 10: Adding Data to a Specific Filegroup
============================================================
Objective:
You want to add a new table to a specific filegroup. Chapter 26 ■ Files, Filegroups, and Integrity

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
CREATE TABLE dbo.Test
       (
        TestID  INT IDENTITY,
        Column1 INT,
        Column2 INT,
        Column3 INT
       )
ON     FG2;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Adding Data to a Specific Filegroup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
