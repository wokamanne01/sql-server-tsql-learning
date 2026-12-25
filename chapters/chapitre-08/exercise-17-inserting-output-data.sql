/*
============================================================
Chapter 08: Inserting Output Data
Exercise 17: Inserting Output Data
============================================================
Objective:
You have an INSERT, UPDATE, DELETE, or MERGE operation with output data that you want to insert into another table. Chapter 8 ■ Inserting, Updating, Deleting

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
-- Create a table variable to hold the output data
-- This could be a temporary or a permanent table.
DECLARE @dml_output TABLE (
    MergeAction             VARCHAR(6),
    DeletedCustomerID       INTEGER,
    DeletedSalesOrderID     INTEGER,
    DeletedTotalDue         MONEY,
    InsertedCustomerID      INTEGER,
    InsertedSalesOrderID    INTEGER,
    InsertedTotalDue        MONEY
    );
-- Insert into the holding table
INSERT INTO @dml_output
        (MergeAction,
         DeletedCustomerID,
         DeletedSalesOrderID,
         DeletedTotalDue,
         InsertedCustomerID,
         InsertedSalesOrderID,
         InsertedTotalDue
        )
-- SELECT from a table source
SELECT  *
-- The FROM clause needs to be a derived table
-- The output columns are its output. FROM (
        MERGE INTO Sales.LargestCustomerOrder AS tgt
            USING
                (SELECT 100 AS CustomerID,
                        205 AS SalesOrderID,
                        2500.00 AS TotalDue
                ) AS src
            ON tgt.CustomerID = src.CustomerID
            WHEN MATCHED AND tgt.TotalDue < src.TotalDue
                THEN UPDATE
                  SET       SalesOrderID = src.SalesOrderID
                         , TotalDue = src.TotalDue
            WHEN NOT MATCHED
                THEN INSERT (
                             CustomerID,
                             SalesOrderID,

SELECT  *
FROM    @dml_output;

UPDATE     100         201          1200.00   100         205          2500.00

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Inserting Output Data
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
