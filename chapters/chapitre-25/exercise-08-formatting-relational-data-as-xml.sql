/*
============================================================
Chapter 25: Formatting Relational Data as XML
Exercise 08: Formatting Relational Data as XML
============================================================
Objective:
You need to convert relational data stored in your database into an XML document.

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
SELECT  ShiftID,
        Name
FROM    AdventureWorks2014.HumanResources.[Shift]
FOR     XML RAW('Shift'),
            ROOT('Shifts'),
            TYPE;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Formatting Relational Data as XML
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
