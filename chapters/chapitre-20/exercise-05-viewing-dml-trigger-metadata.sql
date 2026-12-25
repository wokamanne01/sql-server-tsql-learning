/*
============================================================
Chapter 20: Viewing DML Trigger Metadata
Exercise 05: Viewing DML Trigger Metadata
============================================================
Objective:
You have a number of DML triggers defined in your database, and you want to list these triggers and the objects on which they are defined.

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
-- Show the DML triggers in the current database
USE AdventureWorks2014;
GO

SELECT  OBJECT_NAME(parent_id) AS ParentObjName,
        name AS TriggerName,
        is_instead_of_trigger,
        is_disabled
FROM    sys.triggers t
WHERE   parent_class_desc = 'OBJECT_OR_COLUMN'
ORDER BY OBJECT_NAME(parent_id),Name ;

-- Displays the trigger SQL definition --(if the trigger is not encrypted)
USE AdventureWorks2014;
GO

SELECT  o.name
        , (SELECT definition AS [processing-instruction(definition)]
            FROM sys.sql_modules
            WHERE object_id = m.object_id
            FOR XML PATH(''), TYPE
      ) AS TrigDefinition
FROM    sys.sql_modules m
        INNER JOIN sys.objects o
            ON m.object_id = o.object_id
WHERE   o.type = 'TR'
AND o.name = 'trg_id_ProductInventoryAudit';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Viewing DML Trigger Metadata
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
