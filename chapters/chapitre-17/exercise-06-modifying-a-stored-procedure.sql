/*
============================================================
Chapter 17: Modifying a Stored Procedure
Exercise 06: Modifying a Stored Procedure
============================================================
Objective:
You have an existing stored procedure and want to change its behavior.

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
ALTER PROCEDURE dbo.SEL_Department
      @GroupName NVARCHAR(50)
AS
      SELECT    Name
      FROM      HumanResources.Department
      WHERE     GroupName = @GroupName
      ORDER BY  Name;
      SELECT    @@ROWCOUNT AS DepartmentCount;

EXEC dbo.SEL_Department 'Research and Development';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Modifying a Stored Procedure
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
