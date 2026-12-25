/*
============================================================
Chapter 29: Managing User-Defined Database Roles
Exercise 20: Managing User-Defined Database Roles
============================================================
Objective:
You have several users that require the same permissions within a database. You want to reduce the administration overhead with managing the permissions for this group of users.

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
CREATE ROLE role_name [ AUTHORIZATION owner_name ]

USE TestDB;
GO
EXECUTE sp_helprole;
GO

If you want to change the name of the database role, without also disrupting the role’s current
permissions and membership, you can use the ALTER ROLE command, which has the following syntax:

ALTER ROLE role_name WITH NAME = new_name

DROP ROLE role_name

If a role owns any securables, you’ll need to transfer ownership to a new owner before you can drop the
role.
    In this example, I’ll create a new role in the AdventureWorks2014 database.

USE AdventureWorks2014;
GO
CREATE ROLE HR_ReportSpecialist AUTHORIZATION db_owner;
GO

Use AdventureWorks2014;
GO
GRANT SELECT ON HumanResources.Employee TO HR_ReportSpecialist;
GO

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
GO
ALTER ROLE HR_ReportSpecialist
ADD MEMBER Gargouille;
GO

If later I decide that the name of the role doesn’t match its purpose, I can change its name using ALTER
ROLE.

USE AdventureWorks2014;
GO
ALTER ROLE HR_ReportSpecialist WITH NAME = HumanResources_RS;
GO

USE AdventureWorks2014;
GO
DROP ROLE HumanResources_RS;
GO

USE AdventureWorks2014;
GO
ALTER ROLE HumanResources_RS
DROP MEMBER Gargouille;
GO
DROP ROLE HumanResources_RS;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Managing User-Defined Database Roles
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
