/*
============================================================
Chapter 29: Reporting Fixed Server Role Information
Exercise 12: Reporting Fixed Server Role Information
============================================================
Objective:
You need a report on all users who are members of the sysadmin fixed server role.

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
SELECT name
FROM sys.server_principals
WHERE type_desc = 'SERVER_ROLE';
GO

USE master;
GO
EXECUTE sp_helpsrvrole;
GO

EXECUTE sp_helpsrvrolemember 'sysadmin';

USE master;
GO
SELECT SUSER_NAME(SR.role_principal_id) AS ServerRole
        , SUSER_NAME(SR.member_principal_id) AS PrincipalName
        , SP.sid
    FROM sys.server_role_members SR
    INNER JOIN sys.server_principals SP
        ON SR.member_principal_id = SP.principal_id
    WHERE SUSER_NAME(SR.role_principal_id) = 'sysadmin';
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reporting Fixed Server Role Information
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
