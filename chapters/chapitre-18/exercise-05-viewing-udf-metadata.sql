/*
============================================================
Chapter 18: Viewing UDF Metadata
Exercise 05: Viewing UDF Metadata
============================================================
Objective:
You want to view a list which includes the definitions of all user-defined functions in your database.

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
Use AdventureWorks2014;
GO
SELECT name, o.type_desc
      , (Select definition as [processing-instruction(definition)]
            FROM sys.sql_modules
            Where object_id = s.object_id
            FOR XML PATH(''), TYPE
      )
FROM sys.sql_modules s
INNER JOIN sys.objects o
      ON s.object_id = o.object_id
WHERE o.type IN ('IF', -- Inline Table UDF
      'TF', -- Multistatement Table UDF
      'FN') -- Scalar UDF
;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Viewing UDF Metadata
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
