/*
============================================================
Chapter 21: Creating a User-Defined Error
Exercise 06: Creating a User-Defined Error
============================================================
Objective:
A user-defined error message needs to be created to be used from RAISERROR.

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
USE master
GO
EXEC sp_addmessage 50001, 16,
   N'This is a user-defined error that can be corrected by the user';
GO

SELECT message_id,
         text
FROM sys.messages
WHERE message_id = 50001;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a User-Defined Error
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
