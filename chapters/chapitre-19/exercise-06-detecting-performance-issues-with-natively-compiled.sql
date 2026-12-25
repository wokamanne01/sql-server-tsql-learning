/*
============================================================
Chapter 19: Detecting Performance Issues with Natively Compiled
Exercise 06: Detecting Performance Issues with Natively Compiled
============================================================
Objective:
You want to detect when parameters are being passed to natively compiled stored procedures in a manner that reduces performance.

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
Use an Extended Event (XEvent) session to track the XEvent natively_compiled_proc_slow_parameter_
passing:

CREATE EVENT SESSION [In-Memory Slow Parameter Passing] ON SERVER
ADD EVENT sqlserver.natively_compiled_proc_slow_parameter_passing(
    ACTION(sqlserver.database_id,sqlserver.database_name,sqlserver.sql_text))
ADD TARGET package0.ring_buffer
WITH (STARTUP_STATE=OFF);
GO

ALTER EVENT SESSION [In-Memory Slow Parameter Passing]
ON SERVER
STATE = start;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Detecting Performance Issues with Natively Compiled
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
