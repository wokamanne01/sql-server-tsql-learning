/*
============================================================
Chapter 08: Updating Data and Returning the Affected Rows
Exercise 11: Updating Data and Returning the Affected Rows
============================================================
Objective:
You are required to audit rows that have changed in a given table. Each time the DiscountPct is updated on the Sales.SpecialOffer table, the SpecialOfferID as well as the old and new values of the DiscountPct column should be recorded.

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
UPDATE  Sales.SpecialOffer
SET     DiscountPct *= 1.05
OUTPUT  inserted.SpecialOfferID,
        deleted.DiscountPct AS old_DiscountPct,
        inserted.DiscountPct AS new_DiscountPct
WHERE   Category = 'Customer' ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Updating Data and Returning the Affected Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
