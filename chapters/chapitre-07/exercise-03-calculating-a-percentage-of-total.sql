/*
============================================================
Chapter 07: Calculating a Percentage of Total
Exercise 03: Calculating a Percentage of Total
============================================================
Objective:
With each row in your result set, you want to have the data included so that you are able to calculate what percentage of the total the row is. Chapter 7 ■ Windowing Functions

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
        AccountTotal = SUM(TranAmt) OVER (PARTITION BY AccountId),
        AmountPct = TranAmt / SUM(TranAmt) OVER (PARTITION BY t.AccountId)
FROM    #Transactions AS t

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Calculating a Percentage of Total
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
