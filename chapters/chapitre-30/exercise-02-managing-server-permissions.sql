/*
============================================================
Chapter 30: Managing Server Permissions
Exercise 02: Managing Server Permissions
============================================================
Objective:
You have a login in SQL Server to which you need to grant server-scoped permissions.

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
/*
-- Create recipe login if it doesn't exist
*/
IF NOT EXISTS (SELECT name FROM sys.server_principals

--check for the server role
IF NOT EXISTS (SELECT name FROM sys.server_principals
    WHERE name = 'hdserverstate'
        AND type_desc = 'SERVER_ROLE')
BEGIN
    CREATE SERVER ROLE hdserverstate AUTHORIZATION securityadmin;
    GRANT VIEW SERVER STATE TO hdserverstate;
END

--check for the user
IF NOT EXISTS (SELECT mem.name AS MemberName
    FROM sys.server_role_members rm
        INNER JOIN sys.server_principals sp
            ON rm.role_principal_id = sp.principal_id
        LEFT OUTER JOIN sys.server_principals mem
            ON rm.member_principal_id = mem.principal_id
    WHERE sp.name = 'hdserverstate'
        AND sp.type_desc = 'SERVER_ROLE'
        AND mem.name = 'Gargouille')

BEGIN
    ALTER SERVER ROLE [hdserverstate] ADD MEMBER [Gargouille];
END

USE master; .
GO
GRANT CREATE ANY DATABASE, VIEW ANY DATABASE TO [PETITMOT\JeanLouis];
GO

USE master;
GO
DENY SHUTDOWN TO [PETITMOT\JeanLouis];
GO

USE master;
GO
REVOKE VIEW SERVER STATE FROM hdserverstate
CASCADE;
GO.

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Managing Server Permissions
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
