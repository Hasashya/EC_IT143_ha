

DROP TRIGGER IF EXISTS dbo.trg_hello_world_last_mod_by;
GO

CREATE TRIGGER trg_hello_world_last_mod_by ON dbo.t_helo_world
AFTER UPDATE

AS

/***********************************************************************
NAME:     dbo.trg_hello_world_last_mod_by
PURPOSE:  Hello World — Last Modified By Trigger

MODIFICATION LOG:
Ver    Date          Author     Description
-----  -----------   ---------  ----------------------------------------
1.0    04/18/2026    HMA        1. Built this script for EC IT143

RUNTIME: 1s

NOTES:
Keep track of who last modified each row in the table
using SUSER_NAME() to capture the server login name
************************************************************************/

    UPDATE dbo.t_helo_world
       SET last_modified_by   = SUSER_NAME()
         , last_modified_date = GETDATE()
     WHERE my_message IN
           (
               SELECT DISTINCT my_message
                 FROM Inserted
           );
GO