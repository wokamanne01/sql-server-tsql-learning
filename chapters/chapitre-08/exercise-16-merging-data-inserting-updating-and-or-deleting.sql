/*
============================================================
Chapter 08: Merging Data (Inserting, Updating, and/or Deleting
Exercise 16: Merging Data (Inserting, Updating, and/or Deleting
============================================================
Objective:
You have a table that contains the ID of the last order placed by a customer. Each time a customer places an order, you need to either insert a new record if this is the first order placed by that customer or update an existing row if the c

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
MERGE
    [ INTO ] <target_table> [ [ AS ] table_alias ]
    USING <table_source> [ [ AS ] table_alias ]
    ON <merge_search_condition>

CREATE TABLE Sales.LastCustomerOrder
       (
        CustomerID INT,
        SalesOrderID INT,
        CONSTRAINT pk_LastCustomerOrder PRIMARY KEY CLUSTERED (CustomerId)
       ) ;

DECLARE @CustomerID INT = 100,
        @SalesOrderID INT = 101 ;

MERGE INTO Sales.LastCustomerOrder AS tgt
    USING
        (SELECT @CustomerID AS CustomerID,
                @SalesOrderID AS SalesOrderID
        ) AS src
    ON tgt.CustomerID = src.CustomerID
    WHEN MATCHED
        THEN UPDATE
          SET       SalesOrderID = src.SalesOrderID
    WHEN NOT MATCHED
        THEN INSERT (
                     CustomerID,
                     SalesOrderID
                    )
          VALUES    (src.CustomerID,
                     src.SalesOrderID) ;

SELECT  *
FROM    Sales.LastCustomerOrder ;

SELECT  *
FROM    Sales.LastCustomerOrder ;

CREATE TABLE Sales.LargestCustomerOrder
       (
        CustomerID INT,
        SalesOrderID INT,
               TotalDue MONEY,
        CONSTRAINT pk_LargestCustomerOrder PRIMARY KEY CLUSTERED (CustomerId)
       );

DECLARE @CustomerID INT = 100,
        @SalesOrderID INT = 101 ,
        @TotalDue MONEY = 1000.00;

MERGE INTO Sales.LargestCustomerOrder AS tgt
    USING
        (SELECT @CustomerID AS CustomerID,
                @SalesOrderID AS SalesOrderID,
                @TotalDue AS TotalDue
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
                     TotalDue
                    )
          VALUES    (src.CustomerID,
                     src.SalesOrderID,
                     src.TotalDue);

SELECT  *
FROM    Sales.LargestCustomerOrder;

SELECT  *
FROM    Sales.LargestCustomerOrder;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Merging Data (Inserting, Updating, and/or Deleting
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
