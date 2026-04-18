
-- Q: What is the total amount spent per card member?

-- A: Let's look at the Planet_Express table and find out...

DROP VIEW IF EXISTS dbo.v_simpsons_member_spend_load;
GO

CREATE VIEW dbo.v_simpsons_member_spend_load

AS

/***********************************************************************
NAME:     dbo.v_simpsons_member_spend_load
PURPOSE:  Create the Simpsons Member Spend - Load view

MODIFICATION LOG:
Ver    Date          Author     Description
-----  -----------   ---------  ----------------------------------------
1.0    04/18/2026    HMA        1. Built this script for EC IT143

RUNTIME: 1s

NOTES:
This script exists to help me learn step 4 of 8 in the
Answer Focused Approach for T-SQL Data Manipulation.
Data source: Simpsons Planet_Express table.
************************************************************************/

SELECT   p.Card_Member
       , SUM(p.Amount)  AS total_spent
  FROM   dbo.Planet_Express  AS p
 GROUP BY p.Card_Member;
GO
