/*
============================================================
Chapter 19: Determining Which Objects Are Actively Using
Exercise 05: Determining Which Objects Are Actively Using
============================================================
Objective:
You want to determine which objects from all of the databases on the server are using In-Memory OLTP.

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
SELECT  ca2.database_id,
        database_name = DB_NAME(ca2.database_id),
        dt1.object_type_desc,
        ca2.object_id,
        object_name = OBJECT_SCHEMA_NAME(ca2.object_id, ca2.database_id) + '.' +
                      OBJECT_NAME(ca2.object_id, ca2.database_id)
FROM    sys.dm_os_loaded_modules
        CROSS APPLY (SELECT REPLACE(REPLACE(SUBSTRING(name, CHARINDEX('xtp_', name), 8000),
        '.dll', ''), '_', '.')) ca1(filename)
        CROSS APPLY (SELECT    CONVERT(CHAR(1), PARSENAME(ca1.filename, 3)),
                               CONVERT(INTEGER, PARSENAME(ca1.filename, 2)),
                               CONVERT(INTEGER, PARSENAME(ca1.filename, 1))
                ) ca2(object_type, database_id, object_id)
        JOIN (VALUES ('t', 'Table'), ('v', 'Table Type'), ('p', 'Procedure'))
                dt1(object_type, object_type_desc) ON dt1.object_type = ca2.object_type
WHERE   description = 'XTP Native DLL'
ORDER BY database_name;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Determining Which Objects Are Actively Using
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
