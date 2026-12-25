/*
============================================================
Chapter 04: Generating All Possible Row Combinations
Exercise 05: Generating All Possible Row Combinations
============================================================
Objective:
You want to generate all possible combinations of rows from two tables. You want to generate the Cartesian product described in Recipe 4-1.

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
SELECT  s.CountryRegionCode,
        s.StateProvinceCode,
        t.TaxType,
        t.TaxRate
FROM    Person.StateProvince s
        CROSS JOIN Sales.SalesTaxRate t;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Generating All Possible Row Combinations
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
