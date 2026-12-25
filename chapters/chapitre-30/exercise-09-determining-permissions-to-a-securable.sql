/*
============================================================
Chapter 30: Determining Permissions to a Securable
Exercise 09: Determining Permissions to a Securable
============================================================
Objective:
You want to see the permissions your connection has on a securable.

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
With SQL Server’s nested hierarchy of securable permissions (server, database, and schema), permissions
can be inherited by higher-level scopes. Figuring out what permissions your current login/database
connection has to a securable can become tricky, especially when you add server or database roles to the
equation.
    Understanding what permissions your database connection has to a securable can be determined by
using the HAS_PERMS_BY_NAME function. This system scalar function returns a 1 if the current user has been
granted permissions to the securable and returns 0 if not.
    The syntax for this function is as follows:

EXECUTE AS LOGIN ='testuser';

USE AdventureWorks2014;
GO
SELECT HAS_PERMS_BY_NAME ('AdventureWorks2014', 'DATABASE', 'ALTER');
GO

USE AdventureWorks2014;
GO
SELECT UpdateTable = CASE HAS_PERMS_BY_NAME ('Person.Address', 'OBJECT', 'UPDATE') WHEN 1
THEN 'Yes' ELSE 'No' END ,
SelectFromTable = CASE HAS_PERMS_BY_NAME ('Person.Address', 'OBJECT', 'SELECT') WHEN 1 THEN
'Yes' ELSE 'No' END;
GO:

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Determining Permissions to a Securable
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
