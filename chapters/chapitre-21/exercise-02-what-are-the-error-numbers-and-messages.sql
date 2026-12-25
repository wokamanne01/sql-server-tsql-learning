/*
============================================================
Chapter 21: What Are the Error Numbers and Messages
Exercise 02: What Are the Error Numbers and Messages
============================================================
Objective:
You need to view the error numbers and messages that are contained within an instance of SQL Server.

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
SELECT sl.alias as LangAlias,
           message_id,
           severity,
           text
FROM sys.messages m
        INNER JOIN sys.syslanguages sl
                ON m.language_id = sl.msglangid
WHERE sl.name = 'us_english'
ORDER BY sl.name;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
What Are the Error Numbers and Messages
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
