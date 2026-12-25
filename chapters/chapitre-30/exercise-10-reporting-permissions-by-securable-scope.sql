/*
============================================================
Chapter 30: Reporting Permissions by Securable Scope
Exercise 10: Reporting Permissions by Securable Scope
============================================================
Objective:
You want to provide a list of all permissions for the currently connected user.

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
USE master;
GO
SELECT permission_name
FROM sys.fn_my_permissions(NULL, N'SERVER')
ORDER BY permission_name;
GO

If you have IMPERSONATE permissions on the login or database user, you can also check the permissions
of another principal other than your own by using the EXECUTE AS command. Chapter 18 demonstrated how
to use EXECUTE AS to specify a stored procedure’s security context. You can also use EXECUTE AS in a stand-
alone fashion, using it to switch the security context of the current database session. You can then switch
back to your original security context by issuing the REVERT command.
    The simplified syntax for EXECUTE AS is as follows:

EXECUTE AS { LOGIN | USER } = 'name' [ WITH { NO REVERT } ]

USE master;
GO
EXECUTE AS LOGIN = N'Gargouille';
GO
SELECT permission_name
FROM sys.fn_my_permissions(NULL, N'SERVER')
ORDER BY permission_name;
GO
REVERT;
GO

USE TestDB;
GO
EXECUTE AS USER = N'Gargouille';
GO
SELECT permission_name
FROM sys.fn_my_permissions(N'TestDB', N'DATABASE')
ORDER BY permission_name;
GO
REVERT;
GO

ALTER ANY ASSEMBLY
ALTER ANY CERTIFICATE
CONNECT
CREATE ASSEMBLY
CREATE CERTIFICATE
SELECT

USE AdventureWorks2014;
GO
SELECT subentity_name, permission_name
FROM sys.fn_my_permissions(N'Production.Culture', N'OBJECT')
ORDER BY permission_name, subentity_name;
GO

ALTER

DELETE

EXECUTE

INSERT

SELECT

UPDATE

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reporting Permissions by Securable Scope
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
