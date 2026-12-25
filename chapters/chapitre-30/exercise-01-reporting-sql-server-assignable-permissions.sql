/*
============================================================
Chapter 30: Reporting SQL Server Assignable Permissions
Exercise 01: Reporting SQL Server Assignable Permissions
============================================================
Objective:
You want to list the available permissions within SQL Server.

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

SELECT class_desc, permission_name, covering_permission_name, parent_class_desc, parent_
covering_permission_name
    FROM sys.fn_builtin_permissions(DEFAULT)
    ORDER BY class_desc, permission_name;
GO

USE master;
GO

SELECT permission_name, covering_permission_name, parent_class_desc
    FROM sys.fn_builtin_permissions('schema')
    ORDER BY permission_name;
GO

ALTER            CONTROL               DATABASE

CREATE SEQUENCE   ALTER                  DATABASE

DELETE          CONTROL               DATABASE

EXECUTE         CONTROL               DATABASE

INSERT           CONTROL               DATABASE

SELECT           CONTROL               DATABASE

UPDATE          CONTROL               DATABASE

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reporting SQL Server Assignable Permissions
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
