/*
============================================================
Chapter 17: Returning Output
Exercise 05: Returning Output
============================================================
Objective:
You are writing a stored procedure. You want to return values to the code calling the procedure.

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
CREATE PROCEDURE dbo.SEL_Department
       @GroupName NVARCHAR(50),
       @DeptCount INT OUTPUT
AS
       SELECT   Name
       FROM     HumanResources.Department
       WHERE    GroupName = @GroupName
       ORDER BY Name;
       SELECT   @DeptCount = @@ROWCOUNT;

DECLARE @DeptCount INT;
EXEC dbo.SEL_Department 'Executive General and Administration',
    @DeptCount OUTPUT;
PRINT @DeptCount;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Returning Output
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
