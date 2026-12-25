/*
============================================================
Chapter 19: Determining Which Database Objects Are Configured
Exercise 04: Determining Which Database Objects Are Configured
============================================================
Objective:
You want to determine which database objects are using In-Memory OLTP.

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
SELECT  object_type_desc = 'Table',
        schema_name = OBJECT_SCHEMA_NAME(object_id),
        object_name = name
FROM    sys.tables
WHERE   is_memory_optimized = 1 UNION ALL
SELECT  'Table Type',
        SCHEMA_NAME(schema_id), name
FROM    sys.table_types
WHERE   is_memory_optimized = 1 UNION ALL
SELECT  so.type_desc,
        OBJECT_SCHEMA_NAME(sasm.object_id),
        OBJECT_NAME(sasm.object_id)
FROM    sys.all_sql_modules sasm
        JOIN sys.objects so ON so.object_id = sasm.object_id
WHERE   uses_native_compilation = 1;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Determining Which Database Objects Are Configured
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
