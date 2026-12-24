/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 02: Checking the Database Server Version
====================================================

Objective:
Identify SQL Server version and edition.

Environment:
SQL Server 2022 Express Edition (64-bit)

Author: Anne Wokam
Status: Completed and validated
====================================================
*/

-- Step 1: Retrieve SQL Server version information

SELECT @@VERSION AS SQLServerVersion;

-- Step 2: Retrieve detailed server properties

SELECT
    SERVERPROPERTY('ProductVersion') AS ProductVersion,
    SERVERPROPERTY('ProductLevel') AS ProductLevel,
    SERVERPROPERTY('Edition') AS Edition,
    SERVERPROPERTY('EngineEdition') AS EngineEdition;

/*
Validated results:

ProductVersion : 16.0.1000.6
ProductLevel   : RTM
Edition        : Express Edition (64-bit)
EngineEdition  : 4

Key concepts:

@@VERSION:
Returns SQL Server version information.

SERVERPROPERTY():
Returns specific SQL Server instance properties.

Professional application:
Database administration, compatibility checks,
server diagnostics and migration preparation.
*/
