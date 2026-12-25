/*
============================================================
Chapter 29: Managing User-Defined Server Roles
Exercise 22: Managing User-Defined Server Roles
============================================================
Objective:
You have several users that require the same permissions within an instance. You want to reduce the administration overhead ofh managing the permissions for this group of users.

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
CREATE SERVER ROLE role_name [ AUTHORIZATION server_principal ]

USE master;
GO
CREATE SERVER ROLE hdserverstate AUTHORIZATION securityadmin;
GO

GRANT VIEW SERVER STATE TO hdserverstate;
GO

ALTER SERVER ROLE [hdserverstate] ADD MEMBER [Gargouille];
GO

SELECT sp.name AS RoleName, mem.name AS MemberName
        FROM sys.server_role_members rm
                INNER JOIN sys.server_principals sp
                        ON rm.role_principal_id = sp.principal_id
                LEFT OUTER JOIN sys.server_principals mem
                        ON rm.member_principal_id = mem.principal_id
        WHERE sp.name = 'hdserverstate'
                AND sp.type_desc = 'SERVER_ROLE';

With the login assigned to the user defined server role, I will now test the login to verify it can
query DMVs that hold server state information, such as wait stats. To do so, I can either impersonate the
Gargouille login or I can connect to the server with the Gargouille login.

EXECUTE AS LOGIN = 'Gargouille';
GO
SELECT * FROM sys.dm_os_wait_stats;
GO

With the role working as desired, then more logins can now be added to the role to help minimize the
administration efforts of the helpdesk group, without granting too many permissions.
      If a user from the group no longer needs access, then the login can be removed from the role, as shown
in this next example.

ALTER SERVER ROLE [hdserverstate] DROP MEMBER [Gargouille];
GO

EXECUTE AS LOGIN = 'Gargouille';
GO
SELECT * FROM sys.dm_os_wait_stats

If the role is no longer needed, once all members have been removed, then the role can be dropped as
shown in this next example.

DROP SERVER ROLE [hdserverstate];
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Managing User-Defined Server Roles
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
