
DROP TRIGGER IF EXISTS dbo.trg_hello_world_last_mod;
GO

CREATE TRIGGER trg_hello_world_last_mod ON dbo.t_helo_world
AFTER UPDATE

AS

/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwt_s4_hma
PURPOSE: Hello World — Last Modified Date Trigger

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     04/18/2026    HMA        1. Built this script for EC IT143

RUNTIME: 
1s

NOTES: 
This is where I talk about what this script is, why I built it, and other stuff...
 
******************************************************************************************************************/

-- Q1: How to keep track of when a record was last modified?

    UPDATE dbo.t_helo_world
       SET last_modified_date = GETDATE()

     WHERE my_message IN
           (
               SELECT DISTINCT my_message
                 FROM Inserted
           );
GO

SELECT GETDATE() AS my_date;