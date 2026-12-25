/*
============================================================
Chapter 22: Parameterizing Ad Hoc Queries
Exercise 08: Parameterizing Ad Hoc Queries
============================================================
Objective:
You have an application that performs queries using dynamic SQL and ad hoc queries. You are required to provide a means of preventing SQL injection for use by this application.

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
If stored procedures are not an option for your application, an alternative, the sp_executesql system stored
procedure, addresses the dynamic SQL performance issue by allowing you to create and use a reusable
query execution plan where the only items that change are the query parameters. Parameters are also type
safe, meaning you cannot use them to hold unintended data types. This is a worthy solution when given a
choice between ad hoc statements and stored procedures.
    Using the EXECUTE command, you can execute the contents of a character string within a batch,
procedure, or function. You can also abbreviate EXECUTE to EXEC.
    For example, the following statement performs a SELECT from the Sales.Currency table:

EXEC ('SELECT CurrencyCode FROM Sales.Currency')

USE AdventureWorks2014;
GO
EXECUTE sp_executesql N'SELECT TransactionID, ProductID, TransactionType, Quantity FROM
Production.TransactionHistoryArchive WHERE   ProductID = @ProductID AND
TransactionType = @TransactionType AND Quantity > @Quantity', N'@ProductID int,
@TransactionType char(1), @Quantity int', @ProductID =813, @TransactionType = 'S',
@Quantity = 5
;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Parameterizing Ad Hoc Queries
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
