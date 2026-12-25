/*
============================================================
Chapter 02: Going to a Label in a Transact-SQL Batch
Exercise 06: Going to a Label in a Transact-SQL Batch
============================================================
Objective:
You want to label a specific point in a T-SQL batch. Then you want the ability to have processing jump directly to that point in the code that you have identified by your label.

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
DECLARE @Name nvarchar(50) = 'Engineering';
DECLARE @GroupName nvarchar(50) = 'Research and Development';
DECLARE @Exists bit = 0;

IF EXISTS (
   SELECT Name
   FROM HumanResources.Department
   WHERE Name = @Name)
BEGIN
   SET @Exists = 1;
   GOTO SkipInsert;
END;

INSERT INTO HumanResources.Department
   (Name, GroupName)
   VALUES(@Name , @GroupName);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Going to a Label in a Transact-SQL Batch
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
