/*
============================================================
Chapter 09: Returning the Leftmost or Rightmost Portion of a String
Exercise 05: Returning the Leftmost or Rightmost Portion of a String
============================================================
Objective:
You have a string value and only need the first or last part of the string. For example, you have a report that will list a set of products, but you only have room on the report to display the first ten characters of the product name.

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
SELECT LEFT('I only want the leftmost 10 characters.', 10);

SELECT RIGHT('I only want the rightmost 10 characters.', 10);

SELECT  TOP (5)
        ProductNumber,
        ProductName = LEFT(Name, 10)
FROM    Production.Product;

SELECT  TOP (5)
        CustomerID,
        AccountNumber = CONCAT('AW', RIGHT(REPLICATE('0', 8)
                                     + CAST(CustomerID AS VARCHAR(10)), 8))
FROM    Sales.Customer;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Returning the Leftmost or Rightmost Portion of a String
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
