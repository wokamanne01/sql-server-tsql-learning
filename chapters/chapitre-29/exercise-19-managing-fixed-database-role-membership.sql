/*
============================================================
Chapter 29: Managing Fixed Database Role Membership
Exercise 19: Managing Fixed Database Role Membership
============================================================
Objective:
You have been given a list of new users that need to be added to specific roles within the database.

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
ALTER ROLE database_role_name
ADD MEMBER database_principal

ALTER ROLE database_role_name
DROP MEMBER database_principal

USE TestDB
GO
If not exists (select name from sys.database_principals
        where name = 'Gargouille')
Begin
CREATE LOGIN Gargouille
WITH PASSWORD = 'BigTr3e',
DEFAULT_DATABASE = TestDB;
CREATE USER Gargouille;
END
GO
ALTER ROLE db_datawriter
    ADD MEMBER [GARGOUILLE];
ALTER ROLE db_datareader
    ADD MEMBER [GARGOUILLE];
GO

USE TestDB;
GO
ALTER ROLE db_datawriter
    DROP MEMBER [GARGOUILLE];
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Managing Fixed Database Role Membership
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
