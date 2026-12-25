/*
============================================================
Chapter 31: Changing the Name of Database Items
Exercise 01: Changing the Name of Database Items
============================================================
Objective:
You need to change the name of an item in a database.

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
        Column1 INT,
        Column2 INT,
        CONSTRAINT UK_Test UNIQUE (Column1, Column2)
       );
GO
EXECUTE sp_rename 'dbo.Test', 'MyTestTable', 'object';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Changing the Name of Database Items
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
