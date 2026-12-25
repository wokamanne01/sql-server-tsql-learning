/*
============================================================
Chapter 07: Calculating a “Row X of Y”
Exercise 04: Calculating a “Row X of Y”
============================================================
Objective:
You want your result set to display a “Row X of Y,” where X is the current row number and Y is the total number of rows.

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
SELECT  AccountId,
        TranDate,
        TranAmt,
        AcctRowID = ROW_NUMBER() OVER (PARTITION BY AccountId ORDER BY AccountId, TranDate),
        AcctRowQty = COUNT(*) OVER (PARTITION BY AccountId),
        RowID = ROW_NUMBER() OVER (ORDER BY AccountId, TranDate),
        RowQty = COUNT(*) OVER ()
FROM    #Transactions AS t
ORDER BY AccountId, TranDate;;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Calculating a “Row X of Y”
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
