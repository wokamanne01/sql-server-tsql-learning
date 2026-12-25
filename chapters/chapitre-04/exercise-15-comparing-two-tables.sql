/*
============================================================
Chapter 04: Comparing Two Tables
Exercise 15: Comparing Two Tables
============================================================
Objective:
You have two copies of a table. You want to test for equality. Do both copies have the same row and column values?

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
Begin by creating a copy of the table. For purposes of example in this recipe, use the Password table

SELECT  *
INTO    Person.PasswordCopy
FROM    Person.Password;

SELECT  *,
        COUNT(*) DupeCount,
        'Password' TableName
FROM    Person.Password P
GROUP BY BusinessEntityID,
        PasswordHash,
        PasswordSalt,
        rowguid,
        ModifiedDate
HAVING  NOT EXISTS ( SELECT *,
                            COUNT(*)
                     FROM   Person.PasswordCopy PC
                     GROUP BY BusinessEntityID,
                            PasswordHash,
                            PasswordSalt,
                            rowguid,
                            ModifiedDate
                     HAVING PC.BusinessEntityID = P.BusinessEntityID
                            AND PC.PasswordHash = P.PasswordHash
                            AND PC.PasswordSalt = P.PasswordSalt
                            AND PC.rowguid = P.rowguid
                            AND PC.ModifiedDate = P.ModifiedDate
                            AND COUNT(*) = COUNT(ALL P.BusinessEntityID) )
UNION
SELECT  *,
        COUNT(*) DupeCount,
        'PasswordCopy' TableName
FROM    Person.PasswordCopy PC
GROUP BY BusinessEntityID,
        PasswordHash,
        PasswordSalt,
        rowguid,
        ModifiedDate
HAVING  NOT EXISTS ( SELECT *,
                            COUNT(*)
                     FROM   Person.Password P
                     GROUP BY BusinessEntityID,
                            PasswordHash,
                            PasswordSalt,
                            rowguid,
                            ModifiedDate
                     HAVING PC.BusinessEntityID = P.BusinessEntityID
                            AND PC.PasswordHash = P.PasswordHash
                            AND PC.PasswordSalt = P.PasswordSalt
                            AND PC.rowguid = P.rowguid
                            AND PC.ModifiedDate = P.ModifiedDate
                            AND COUNT(*) = COUNT(ALL PC.BusinessEntityID) );

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Comparing Two Tables
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
