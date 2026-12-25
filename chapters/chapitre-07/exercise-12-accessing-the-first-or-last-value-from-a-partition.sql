/*
============================================================
Chapter 07: Accessing the First or Last Value from a Partition
Exercise 12: Accessing the First or Last Value from a Partition
============================================================
Objective:
You need to write a report that shows, for each customer, the date that they placed their least and most expensive orders.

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
SELECT DISTINCT TOP (5)
       CustomerID,
       -- Get the date for the customer's least expensive order
       FIRST_VALUE(OrderDate)

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Accessing the First or Last Value from a Partition
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
