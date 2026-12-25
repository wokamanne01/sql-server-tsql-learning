/*
============================================================
Chapter 24: Creating Statistics on a Subset of Rows
Exercise 07: Creating Statistics on a Subset of Rows
============================================================
Objective:
You have a very large table that is frequently queried. Most of the queries performed are against a range of data that comprises less than 20 percent of the records in the table. You have determined that the indexes are appropriate, but you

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
Create filtered statistics.
    In Chapter 16, I demonstrated the ability to create filtered, nonclustered indexes that cover a small
percentage of rows. Doing this reduced the index size and improved the performance of queries that needed
to read only a fraction of the index entries that they would otherwise have to process. Creating a filtered
index also creates associated statistics.
    These statistics use the same filter predicate and can result in more-accurate results because the
sampling is against a smaller row set.
    You can also explicitly create filtered statistics using the CREATE STATISTICS command. Similar to
creating a filtered index, filtered statistics support filter predicates for several comparison operators to be
used, including IS, IS NOT, =, <>, >, <, and more.
    The following query demonstrates creating filtered statistics on a range of values for the UnitPrice
column in the Sales.SalesOrderDetail table:

USE AdventureWorks2014;
GO
CREATE STATISTICS Stats_SalesOrderDetail_UnitPrice_Filtered ON Sales.SalesOrderDetail
(UnitPrice)
WHERE UnitPrice >= 1000.00 AND UnitPrice <= 1500.00
WITH FULLSCAN;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating Statistics on a Subset of Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
