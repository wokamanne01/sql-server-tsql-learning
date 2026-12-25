/*
============================================================
Chapter 16: Controlling Index Creation Parallelism
Exercise 10: Controlling Index Creation Parallelism
============================================================
Objective:
You need to limit the number of processors that index creation can utilize.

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
If you are using SQL Server Enterprise Edition with a multiprocessor server, you can control or limit the
number of processors potentially used in an index-creation operation by using the MAXDOP index option.
Parallelism, which in this context is the use of two or more processors to fulfill a single query statement, can
potentially improve the performance of the index-creation operation.
    The syntax for this option, which can be used with both CREATE INDEX and ALTER INDEX, is as follows:

USE AdventureWorks2014;
GO
CREATE NONCLUSTERED INDEX NI_Address_AddressLine1
  ON Person.Address (AddressLine1)
  WITH (MAXDOP = 4);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Controlling Index Creation Parallelism
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
