/*
============================================================
Chapter 17: Specifying a Security Context
Exercise 13: Specifying a Security Context
============================================================
Objective:
You want to specify the source for the rights and privileges under which a stored procedure executes. For example, you might want a caller to be able to execute a procedure but also to not have the privileges needed to execute the SELECT st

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
Create or alter the procedure and specify the EXECUTE AS clause to define the security context under which a
stored procedure is executed, regardless of the caller. The options for EXECUTE AS in a stored procedure are
as follows:

EXECUTE AS { CALLER | SELF | OWNER | 'user_name' }

CREATE PROCEDURE HumanResources.SEL_Department
      @GroupName NVARCHAR(50)
WITH EXECUTE AS OWNER
AS
      SELECT    Name
      FROM      HumanResources.Department
      WHERE     GroupName = @GroupName
      ORDER BY  Name;
      SELECT    @@ROWCOUNT AS DepartmentCount;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Specifying a Security Context
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
