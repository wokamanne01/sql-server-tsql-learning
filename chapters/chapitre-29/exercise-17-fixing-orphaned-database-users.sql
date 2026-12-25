/*
============================================================
Chapter 29: Fixing Orphaned Database Users
Exercise 17: Fixing Orphaned Database Users
============================================================
Objective:
You have restored a database to a different server. The database users in the restored database have lost their association to the server logins. You need to restore the association between login and database user.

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
If not exists (select name from sys.server_principals
            where name ='Gargouille')
Begin
CREATE LOGIN Gargouille
WITH PASSWORD = 'BigTr3e',
DEFAULT_DATABASE = AdventureWorks2014;
End
GO
If not exists (select name from sys.database_principals
            where name = 'Gargouille')
Begin
CREATE USER Gargouille;
END
DROP LOGIN [GARGOUILLE];
CREATE LOGIN Gargouille
WITH PASSWORD = 'BigTr3e',
DEFAULT_DATABASE = AdventureWorks2014;
GO

USE AdventureWorks2014;
GO
SELECT dp.name AS OrphanUser, dp.sid AS OrphanSid
FROM sys.database_principals dp
LEFT OUTER JOIN sys.server_principals sp
    ON dp.sid = sp.sid

If you RESTORE a database from a different SQL Server instance onto a new SQL Server instance—and
the database users don’t have associated logins on the new SQL Server instance—the database users can
become “orphaned.” If there are logins with the same name on the new SQL Server instance that match the
name of the database users, the database users still may be orphaned in the database if the login sid doesn’t
match the restored database user sid.
    Beginning with SQL Server 2005 Service Pack 2, you can use the ALTER USER WITH LOGIN command to
remap login/user associations. This applies to both SQL and Windows accounts, which is very useful if the
underlying Windows user or group has been re-created in Active Directory and now has an identifier that no
longer maps to the generated sid on the SQL Server instance.
    The following query demonstrates remapping the orphaned database user Gargouille to the associated
server login:

USE AdventureWorks2014;
GO
ALTER USER Gargouille WITH LOGIN = Gargouille;
GO

USE TestDB;
GO
ALTER USER [FeeDauphin]
WITH LOGIN = [PETITMOT\FeeDauphin];
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Fixing Orphaned Database Users
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
