/*
============================================================
Chapter 08: Inserting Results from a Stored Procedure
Exercise 06: Inserting Results from a Stored Procedure
============================================================
Objective:
You want to insert multiple rows into a table based on the results of a stored procedure.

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
INSERT [INTO] table_or_view_name [(column_list)] EXEC stored_procedure_name

CREATE PROCEDURE dbo.usp_SEL_Production_TransactionHistory
       @ModifiedStartDT DATETIME,
       @ModifiedEndDT DATETIME
AS
       SELECT   TransactionID,
                ProductID,
                ReferenceOrderID,
                ReferenceOrderLineID,
                TransactionDate,
                TransactionType,
                Quantity,
                ActualCost,
                ModifiedDate
       FROM     Production.TransactionHistory
       WHERE    ModifiedDate BETWEEN @ModifiedStartDT
                             AND     @ModifiedEndDT
                AND TransactionID NOT IN (
                SELECT  TransactionID
                FROM    Production.TransactionHistoryArchive) ;
GO

EXEC dbo.usp_SEL_Production_TransactionHistory '2013-09-01', '2013-09-02';

INSERT  Production.TransactionHistoryArchive
        (TransactionID,
         ProductID,
         ReferenceOrderID,
         ReferenceOrderLineID,
         TransactionDate,
         TransactionType,
         Quantity,
         ActualCost,
         ModifiedDate)
        EXEC dbo.usp_SEL_Production_TransactionHistory '2013-09-01', '2013-09-02' ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Inserting Results from a Stored Procedure
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
