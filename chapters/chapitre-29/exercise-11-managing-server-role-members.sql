/*
============================================================
Chapter 29: Managing Server Role Members
Exercise 11: Managing Server Role Members
============================================================
Objective:
You have a new user account that you need to create. Upon creation of this account, the user needs to be added to the diskadmin fixed server role.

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
ALTER SERVER ROLE server_role_name
    ADD MEMBER server_principal

USE master;
GO
CREATE LOGIN Gargouille WITH PASSWORD = 'De3pd@rkCave';
GO
ALTER SERVER ROLE diskadmin
    ADD MEMBER Gargouille;
GO

ALTER SERVER ROLE server_role_name
    DROP MEMBER server_principal

USE master;
GO
ALTER SERVER ROLE diskadmin
    DROP MEMBER [Gargouille];
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Managing Server Role Members
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
