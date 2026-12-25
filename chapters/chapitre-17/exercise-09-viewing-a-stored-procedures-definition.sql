/*
============================================================
Chapter 17: Viewing a Stored Procedure’s Definition
Exercise 09: Viewing a Stored Procedure’s Definition
============================================================
Objective:
You want to view the definition for a stored procedure so that you can ascertain exactly how that procedure operates.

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
EXEC sp_helptext 'LookupByAccount';

SELECT  definition
FROM    sys.sql_modules m
        INNER JOIN sys.objects o
            ON m.object_id = o.object_id
WHERE   o.type = 'P'
        AND o.name = 'LookupByAccount';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Viewing a Stored Procedure’s Definition
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
