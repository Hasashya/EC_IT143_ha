/***********************************************************************
NAME:     EC_IT143_W6.4_performance_analysis_hma.sql
PURPOSE:  Performance Analysis — Execution Plans and Missing Index
          Recommendations using AdventureWorks2022

MODIFICATION LOG:
Ver    Date          Author     Description
-----  -----------   ---------  ----------------------------------------
1.0    04/18/2026    HMA        1. Built this script for EC IT143

RUNTIME: 1s

NOTES:
This script demonstrates how to identify missing indexes using
execution plans in SSMS and how to create those indexes to
improve query performance. Two different tables are used.
Resources used:
https://www.geeksforgeeks.org/sql/sql-indexes/
https://learn.microsoft.com/en-us/sql/relational-databases/performance/performance-monitoring-and-tuning-tools
************************************************************************************************************************************/


-- QUERY 1 — BEFORE INDEX
-- Table: Person.Address
-- Unindexed character field: City
-- see Execution Plan: then Execute
-- Note the Missing Index recommendation and Estimated Subtree Cost

USE AdventureWorks2022;

SELECT pa.*
  FROM Person.Address AS pa
 WHERE pa.City = 'Bothell';






-- INDEX 1 — CREATED FROM MISSING INDEX RECOMMENDATION
-- Right click the green Missing Index bar
-- Select Missing Index Details to get this script
-- Name the index before running

 /*
Missing Index Details from SQLQuery37.sql - (local).AdventureWorks2022 (ALIHP\ALI HP (66))
The Query Processor estimates that implementing the following index could improve the query cost by 91.0545%.
*/

USE [AdventureWorks2022]
GO
CREATE NONCLUSTERED INDEX IX_Address_City
ON [Person].[Address] ([City])
WITH (DROP_EXISTING = ON);


GO


-- QUERY 1 — AFTER INDEX
-- Re-run with Execution Plan to confirm improvement
-- Operation changed from Index Scan to Index Seek


SELECT pa.*
  FROM Person.Address AS pa
 WHERE pa.City = 'Bothell';






-- QUERY 2 — BEFORE INDEX
-- Table: Person.Person
-- Unindexed character field: LastName
-- Note the Missing Index recommendation and Estimated Subtree Cost


SELECT pp.*
  FROM Person.Person AS pp
 WHERE pp.LastName = 'Smith';



-- INDEX 2 — CREATED FROM MISSING INDEX RECOMMENDATION
-- Table: Person.Person
-- Field: LastName

IF EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Person_LastName' 
           AND object_id = OBJECT_ID('Person.Person'))
BEGIN
    DROP INDEX IX_Person_LastName ON Person.Person;
END
GO

CREATE NONCLUSTERED INDEX IX_Person_LastName
    ON Person.Person (LastName);

GO



-- QUERY 2 — AFTER INDEX
-- Re-run with Execution Plan to confirm improvement
-- Operation should change from Index Scan to Index Seek


SELECT pp.*
  FROM Person.Person AS pp
 WHERE pp.LastName = 'Smith';