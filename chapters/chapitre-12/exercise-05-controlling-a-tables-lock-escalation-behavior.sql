/*
============================================================
Chapter 12: Controlling a Table’s Lock-Escalation Behavior
Exercise 05: Controlling a Table’s Lock-Escalation Behavior
============================================================
Objective:
You want to alter how SQL Server behaves with regard to lock escalation.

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
USE AdventureWorks2014;
GO
ALTER TABLE Person.Address
    SET ( LOCK_ESCALATION = AUTO );

SELECT lock_escalation,lock_escalation_desc
FROM sys.tables WHERE name='Address';
GO

USE AdventureWorks2014;
GO
ALTER TABLE Person.Address
SET ( LOCK_ESCALATION = DISABLE);

SELECT lock_escalation,lock_escalation_desc
FROM sys.tables WHERE name='Address';
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Controlling a Table’s Lock-Escalation Behavior
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
