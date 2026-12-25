/*
============================================================
Chapter 09: Changing Between Lowercase and Uppercase
Exercise 10: Changing Between Lowercase and Uppercase
============================================================
Objective:
You have some text that, for reporting purposes, you would like to return as all uppercase or all lowercase.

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
SELECT  DocumentSummary
FROM    Production.Document
WHERE   FileName = 'Installing Replacement Pedals.doc';

SELECT  LOWER(DocumentSummary)
FROM    Production.Document
WHERE   FileName = 'Installing Replacement Pedals.doc';

SELECT  UPPER(DocumentSummary)
FROM    Production.Document
WHERE   FileName = 'Installing Replacement Pedals.doc';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Changing Between Lowercase and Uppercase
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
