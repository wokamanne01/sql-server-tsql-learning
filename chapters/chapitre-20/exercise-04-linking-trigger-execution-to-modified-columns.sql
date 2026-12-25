/*
============================================================
Chapter 20: Linking Trigger Execution to Modified Columns
Exercise 04: Linking Trigger Execution to Modified Columns
============================================================
Objective:
You want to prevent updates to one column in a specific table.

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
CREATE TRIGGER HumanResources.trg_U_Department ON HumanResources.Department
       AFTER UPDATE
AS
       IF UPDATE(GroupName)
          BEGIN
                PRINT 'Updates to GroupName require DBA involvement.' ;
                ROLLBACK  ;
          END
GO

UPDATE  HumanResources.Department
SET     GroupName = 'Research and Development'
WHERE   DepartmentID = 10 ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Linking Trigger Execution to Modified Columns
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
