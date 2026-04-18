CREATE PROCEDURE dbo.usp_helo_world_load

AS

/***********************************************************************
NAME:     dbo.usp_helo_world_load
PURPOSE:  Hello World - Load user stored procedure

MODIFICATION LOG:
Ver    Date          Author     Description
-----  -----------   ---------  ----------------------------------------
1.0    04/18/2026    ALI         1. Built this script for EC IT143

RUNTIME: 1s

NOTES:
This script exists to help me learn step 7 of 8 in the 
Answer Focused Approach for T-SQL Data Manipulation
************************************************************************/

BEGIN

     -- 1) Reload data
     TRUNCATE TABLE dbo.t_helo_world;

     INSERT INTO dbo.t_helo_world
            SELECT  v.my_message
                  , v.current_date_time
              FROM  dbo.v_helo_world_load AS v;

     -- 2) Review results
     SELECT t.*
       FROM dbo.t_helo_world AS t;

END;
GO