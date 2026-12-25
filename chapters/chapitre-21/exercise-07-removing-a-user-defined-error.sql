/*
============================================================
Chapter 21: Removing a User-Defined Error
Exercise 07: Removing a User-Defined Error
============================================================
Objective:
A user-defined error has been created and needs to be removed. Chapter 21 ■ Error Handling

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

IF EXISTS ( SELECT 1/0 FROM sys.messages WHERE message_id = 50001)
BEGIN
  EXEC sp_dropmessage 50001;
END
GO

/* Confirm the error has been deleted */
SELECT message_id,
         text
FROM sys.messages
WHERE message_id = 50001;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Removing a User-Defined Error
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
