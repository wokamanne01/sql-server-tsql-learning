/*
============================================================
Chapter 30: Querying Captured Audit Data
Exercise 16: Querying Captured Audit Data
============================================================
Objective:
After enabling auditing on your SQL Server Instance, you now need to report on the audit data that has been captured.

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
With the auditing solution provided through the previous recipes, we will need to use the fn_get_audit_
file function.
    The previous recipes have built up to the actual demonstration of SQL Server’s auditing capabilities. To
begin the recipe, we will enable the Server Audit object created a few recipes ago. Recall that we had defined
this Server Audit object to write to a binary file under the C:\Apress folder. To enable the audit, we use the
ALTER SERVER AUDIT command and configure the STATE option:

USE master;
GO
ALTER SERVER AUDIT [TroisMots_Server_Audit] WITH (STATE = ON);
GO

USE master;
GO
/*
-- Create new login (not auditing this, but using it for recipe)
*/
CREATE LOGIN TestAudit WITH PASSWORD = 'C83D7F50-9B9E';
GO
/*
-- Add to server role bulkadmin
*/
EXECUTE sp_addsrvrolemember 'TestAudit', 'bulkadmin';
GO
/*
-- Back up AdventureWorks2014 database
*/
BACKUP DATABASE AdventureWorks2014 TO DISK = 'C:\Apress\Example_AW.BAK';
GO
/*

-- Perform a DBCC on AdventureWorks2014
*/
DBCC CHECKDB('AdventureWorks2014');
GO
/*
-- Perform some AdventureWorks2014 actions
*/
USE AdventureWorks2014
GO
/*
-- Create a new user and then execute under that
-- user's context
*/
CREATE USER TestAudit FROM LOGIN TestAudit
EXECUTE AS USER = 'TestAudit'
/*
-- Revert back to me (in this case a login with sysadmin perms)
*/
REVERT;
GO
/*
-- Perform an INSERT, UPDATE, and DELETE -- from Sales.CreditCard
*/
INSERT Into Sales.CreditCard (CardType, CardNumber,ExpMonth,ExpYear,ModifiedDate)
    VALUES('Vista', '8675309153332145',11,2003,GetDate());

UPDATE Sales.CreditCard SET CardType = 'Colonial'
    WHERE CardNumber = '8675309153332145';
DELETE Sales.CreditCard
    WHERE CardNumber = '8675309153332145';
GO

USE master;
GO
SELECT af.event_time, af.succeeded,
af.target_server_principal_name, object_name
FROM fn_get_audit_file('C:\Apress\TroisMots_Server_Audit_*', default, default) af
INNER JOIN sys.dm_audit_actions aa
    ON af.action_id = aa.action_id
WHERE aa.name = 'ADD MEMBER'
    AND aa.class_desc = 'SERVER ROLE';
GO

USE master;
GO
SELECT af.event_time,
af.database_principal_name
FROM fn_get_audit_file('C:\Apress\TroisMots_Server_Audit_*', default, default) af
INNER JOIN sys.dm_audit_actions aa
    ON af.action_id = aa.action_id

GO
    This query returns the following result set.

USE master;
GO
SELECT event_time, statement
FROM fn_get_audit_file('C:\Apress\TroisMots_Server_Audit_*', default, default) af
INNER JOIN sys.dm_audit_actions aa
    ON af.action_id = aa.action_id
WHERE aa.name = 'BACKUP'
    AND aa.class_desc = 'DATABASE';
GO

USE master;
GO
SELECT DISTINCT
aa.name,
database_principal_name,
target_server_principal_name,
object_name
FROM fn_get_audit_file('C:\Apress\TroisMots_Server_Audit_*', default, default) af
INNER JOIN sys.dm_audit_actions aa
    ON af.action_id = aa.action_id;
GO

BACKUP                  dbo                             AdventureWorks2014

DBCC                    dbo

DELETE                  dbo                               CreditCard

INSERT                   dbo                               CreditCard

UPDATE                  dbo                               CreditCard

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Querying Captured Audit Data
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
