/*
============================================================
Chapter 29: Altering a SQL Server Login
Exercise 08: Altering a SQL Server Login
============================================================
Objective:
You need to change the password for a SQL Server login.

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
ALTER LOGIN login_name { ENABLE | DISABLE
WITH PASSWORD = ' password '
[ OLD_PASSW0RD = ' oldpassword '
| [ MUST_CHANGE | UNLOCK ] ]
DEFAULT_DATABASE = database
DEFAULT_LANGUAGE = language
NAME = login_name
CHECK_POLICY = { ON | OFF }
CHECK_EXPIRATION = { ON | OFF }
CREDENTIAL = credentialjiame I   NO CREDENTIAL }

USE master;
GO
ALTER LOGIN Gaston
WITH PASSWORD = 'Chuch0t3r'
OLD_PASSWORD = 'Tr0isM0ts';
GO

USE master;
GO
ALTER LOGIN Gaston
WITH DEFAULT_DATABASE = [AdventureWorks2014];
GO

USE master;
GO
ALTER LOGIN Gaston
WITH NAME = HyBrasil, PASSWORD = 'UC@ntCMe';
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Altering a SQL Server Login
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
