/*
============================================================
Chapter 17: Flushing the Procedure Cache
Exercise 15: Flushing the Procedure Cache
============================================================
Objective:
You want to remove all cached query plans from the plan cache. For example, you might want to test procedure performance against a so-called cold cache, reproducing the cache as though SQL Server had just been restarted. ■■Caution Think ver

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
Execute the DBCC FREEPROCCACHE command to clear existing cached plans. If you like, you can query the
number of cached query plans first. Here’s an example:

SELECT  COUNT(*) 'CachedPlansBefore'
FROM    sys.dm_exec_cached_plans;

DBCC FREEPROCCACHE;
SELECT  COUNT(*) 'CachedPlansAfter'
FROM    sys.dm_exec_cached_plans;

DBCC execution completed. If DBCC printed error messages, contact your system
administrator.
CachedPlansAfter
----------------

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Flushing the Procedure Cache
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
