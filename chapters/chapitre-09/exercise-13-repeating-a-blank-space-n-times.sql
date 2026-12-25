/*
============================================================
Chapter 09: Repeating a Blank Space N Times
Exercise 13: Repeating a Blank Space N Times
============================================================
Objective:
You are formatting a set of values for display and you would like the values to be returned as a one-column result set and be aligned in 20-character columns.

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
DECLARE @animals TABLE
    (
     string1 VARCHAR(20),
     string2 VARCHAR(20),
     string3 VARCHAR(20)
    );
INSERT  @animals
VALUES  ('elephant', 'dog', 'giraffe'),
        ('kitty', 'puppy', 'ant'),
        ('chicken', 'fish', 'marmacet');

SELECT  CONCAT(string1, SPACE(20 - LEN(string1)),
               string2, SPACE(20 - LEN(string2)),
               string3, SPACE(20 - LEN(string3)))
            AS formatted_string
FROM    @animals;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Repeating a Blank Space N Times
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
