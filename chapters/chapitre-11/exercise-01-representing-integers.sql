/*
============================================================
Chapter 11: Representing Integers
Exercise 01: Representing Integers
============================================================
Objective:
You are writing T-SQL or creating a table and want to represent integer data in a binary format.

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
DECLARE @bip bigint, @bin bigint
DECLARE @ip int, @in int
DECLARE @sip smallint, @sin smallint
DECLARE @ti tinyint

SET @bip =  9223372036854775807   /*  2^63-1 */
SET @bin =  -9223372036854775808  /* -2^63   */
SET @ip  =            2147483647  /*  2^31-1 */
SET @in  =           -2147483648  /* -2^31   */
SET @sip =                 32767  /*  2^15-1 */
SET @sin =                -32768  /* -2^15   */
SET @ti  =                   255  /*  2^8-1  */

SELECT 'bigint' AS type_name, @bip AS max_value, @bin AS min_value
UNION ALL
SELECT 'int', @ip, @in
UNION ALL
SELECT 'smallint', @sip, @sin
UNION ALL
SELECT 'tinyint', @ti, 0
ORDER BY max_value DESC;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Representing Integers
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
