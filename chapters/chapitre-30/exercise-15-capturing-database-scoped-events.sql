/*
============================================================
Chapter 30: Capturing Database-Scoped Events
Exercise 15: Capturing Database-Scoped Events
============================================================
Objective:
You have just learned that you need to audit some database-scoped events.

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
CREATE DATABASE AUDIT SPECIFICATION audit_specification_name {
[ FOR SERVER AUDIT audit_name ] [ { ADD (
{ <audit_action_specification> | audit_action_group_name } )
} [, ---n]  ] [ WITH ( STATE = { ON | OFF } ) ] }

USE master;
GO
SELECT name
FROM sys.dm_audit_actions
WHERE configuration_level = 'Action'
AND class_desc = 'OBJECT'
ORDER BY name;
GO

USE master;
GO
SELECT name
FROM sys.dm_audit_actions
WHERE configuration_level = 'Group'
AND class_desc = 'DATABASE'
ORDER BY name;
GO

USE AdventureWorks2014;
GO
CREATE DATABASE AUDIT SPECIFICATION AdventureWorks2014_DB_Spec
    FOR SERVER AUDIT TroisMots_Server_Audit
    ADD (DATABASE_PRINCIPAL_IMPERSONATION_GROUP)
    , ADD (INSERT, UPDATE, DELETE ON Sales.CreditCard BY public)
WITH (STATE = ON);
GO

USE AdventureWorks2014;
GO
SELECT database_specification_id,name,is_state_enabled
FROM sys.database_audit_specifications;
GO

USE AdventureWorks2014;
GO
SELECT audit_action_name, class_desc, is_group
,ObjectNM = CASE
    WHEN major_id > 0 THEN OBJECT_NAME(major_id, DB_ID()) ELSE 'N/A' END
FROM sys.database_audit_specification_details
WHERE database_specification_id = 65536;
GO

DELETE               OBJECT_OR_COLUMN    0           CreditCard

INSERT               OBJECT_OR_COLUMN    0           CreditCard

UPDATE               OBJECT_OR_COLUMN    0           CreditCard

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Capturing Database-Scoped Events
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
