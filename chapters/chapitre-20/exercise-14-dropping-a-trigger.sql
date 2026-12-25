/*
============================================================
Chapter 20: Dropping a Trigger
Exercise 14: Dropping a Trigger
============================================================
Objective:
You are deploying a new version of your database schema, and DML is now executed through stored procedures. You have consolidated the business logic that was enforced by your triggers into these stored procedures; it is now time to drop the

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
DROP TRIGGER schema_name.trigger_name [ ,...n ]

DROP TRIGGER trigger_name [ ,...n ]
ON { DATABASE | ALL SERVER }

-- Switch context back to the AdventureWorks2014 database
USE AdventureWorks2014 ;
GO
-- Drop a DML trigger
DROP TRIGGER dbo.trg_i_TestTriggerOrder ;
-- Drop multiple DML triggers
DROP TRIGGER dbo.trg_i_TestTriggerOrder2, dbo.trg_i_TestTriggerOrder3 ;
-- Drop a DDL trigger
DROP TRIGGER db_trg_INDEXChanges
ON DATABASE;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Dropping a Trigger
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
