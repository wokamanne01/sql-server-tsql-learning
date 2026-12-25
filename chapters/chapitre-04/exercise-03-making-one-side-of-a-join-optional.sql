/*
============================================================
Chapter 04: Making One Side of a Join Optional
Exercise 03: Making One Side of a Join Optional
============================================================
Objective:
You want rows returned from one table in a join even when there are no corresponding rows in the other table. For example, you want to list states and provinces and their tax rates. Sometimes no tax rate is on file. In those cases, you stil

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
        LEFT OUTER JOIN Sales.SalesTaxRate t
            ON s.StateProvinceID = t.StateProvinceID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Making One Side of a Join Optional
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
