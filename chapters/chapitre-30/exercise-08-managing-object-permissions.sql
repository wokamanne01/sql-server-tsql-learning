/*
============================================================
Chapter 30: Managing Object Permissions
Exercise 08: Managing Object Permissions
============================================================
Objective:
After having defined permissions at the schema scope, you have determined that you need to define additional permissions for a specific set of tables.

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
GRANT DELETE, INSERT, SELECT, UPDATE ON HumanResources.Department TO TestUser;
GO

USE AdventureWorks2014;
GO
CREATE ROLE ReportViewers
GRANT EXECUTE, VIEW DEFINITION ON dbo.uspGetManagerEmployees TO ReportViewers;
GO

USE AdventureWorks2014;
GO
DENY ALTER ON HumanResources.Department TO TestUser;
GO

USE AdventureWorks2014;
GO
REVOKE INSERT, UPDATE, DELETE ON HumanResources.Department TO TestUser;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Managing Object Permissions
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
