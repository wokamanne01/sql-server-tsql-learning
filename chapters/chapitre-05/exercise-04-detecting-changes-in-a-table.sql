/*
============================================================
Chapter 05: Detecting Changes in a Table
Exercise 04: Detecting Changes in a Table
============================================================
Objective:
You need to determine whether any changes have been made to the data in a column.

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
IF OBJECT_ID('tempdb.dbo.[#Recipe5.4]') IS NOT NULL DROP TABLE [#Recipe5.4];
CREATE TABLE [#Recipe5.4]
(
    StudentID INTEGER,
    Grade     INTEGER
);

INSERT INTO [#Recipe5.4] (StudentID, Grade)
VALUES  (1, 100),
        (1, 95)

SELECT  StudentID, CHECKSUM_AGG(Grade) AS GradeChecksumAgg
FROM    [#Recipe5.4]
GROUP BY StudentID;

UPDATE  [#Recipe5.4]
SET     Grade = 99
WHERE   Grade = 95;

SELECT  StudentID, CHECKSUM_AGG(Grade) AS GradeChecksumAgg
FROM    [#Recipe5.4]
GROUP BY StudentID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Detecting Changes in a Table
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
