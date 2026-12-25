/*
============================================================
Chapter 13: Using Unique Identifiers Across Multiple Tables
Exercise 22: Using Unique Identifiers Across Multiple Tables
============================================================
Objective:
You need to have a unique identifier across multiple tables that is sequentially incremented.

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
CREATE SEQUENCE dbo.MySequence
    AS INTEGER
       START WITH 1
       INCREMENT BY 1;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Using Unique Identifiers Across Multiple Tables
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
