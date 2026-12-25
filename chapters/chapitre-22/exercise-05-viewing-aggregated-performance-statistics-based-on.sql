/*
============================================================
Chapter 22: Viewing Aggregated Performance Statistics Based on
Exercise 05: Viewing Aggregated Performance Statistics Based on
============================================================
Objective:
You have an application that utilizes ad hoc queries. You need to aggregate performance statistics for similar ad hoc queries.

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
USE AdventureWorks2014;
GO
SELECT BusinessEntityID
FROM Purchasing.vVendorWithContacts
WHERE EmailAddress = 'cheryl1@adventure-works.com';
GO
SELECT BusinessEntityID
FROM Purchasing.vVendorWithContacts
WHERE EmailAddress = 'stuart2@adventure-works.com';
GO
SELECT BusinessEntityID
FROM Purchasing.vVendorWithContacts
WHERE EmailAddress = 'suzanne0@adventure-works.com';
GO

USE AdventureWorks2014;
GO
SELECT  t.text,
st.total_logical_reads
FROM sys.dm_exec_query_stats st
CROSS APPLY sys.dm_exec_sql_text(st.sql_handle) t
WHERE t.text LIKE '%Purchasing.vVendorWithContacts%';

USE AdventureWorks2014;
GO
SELECT
MAX(t.text) as query_text,
COUNT(t.text) query_count,
SUM(st.total_logical_reads) total_logical_reads
FROM sys.dm_exec_query_stats st
CROSS APPLY sys.dm_exec_sql_text(st.sql_handle) t
WHERE text LIKE '%Purchasing.vVendorWithContacts%'
GROUP BY st.query_hash;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Viewing Aggregated Performance Statistics Based on
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
