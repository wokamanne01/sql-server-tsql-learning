/*
============================================================
Chapter 19: Creating a Natively Compiled Stored Procedure
Exercise 03: Creating a Natively Compiled Stored Procedure
============================================================
Objective:
You wish to further increase the performance of your data-manipulation operations by utilizing a natively compiled procedure. Chapter 19 ■ In-Memory OLTP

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
CREATE PROCEDURE dbo.imProc
WITH NATIVE_COMPILATION, SCHEMABINDING, EXECUTE AS OWNER
AS
BEGIN ATOMIC WITH (TRANSACTION ISOLATION LEVEL = SNAPSHOT, LANGUAGE = N'us_english')
    DECLARE @TV dbo.imTV;
    INSERT INTO @TV VALUES (4);
    INSERT INTO @TV VALUES (5);
    INSERT INTO @TV VALUES (6);
    SELECT Col1 FROM @TV;
END;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Natively Compiled Stored Procedure
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
