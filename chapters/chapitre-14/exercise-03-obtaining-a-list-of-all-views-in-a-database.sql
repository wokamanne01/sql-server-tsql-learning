/*
============================================================
Chapter 14: Obtaining a List of All Views in a Database
Exercise 03: Obtaining a List of All Views in a Database
============================================================
Objective:
You need to know the names of all of the views in a database.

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
SELECT  OBJECT_SCHEMA_NAME(v.object_id) AS SchemaName,
        v.name
FROM    sys.views AS v ;

SELECT  OBJECT_SCHEMA_NAME(o.object_id) AS SchemaName,
        o.name
FROM    sys.objects AS o
WHERE   o.type = 'V' ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Obtaining a List of All Views in a Database
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
