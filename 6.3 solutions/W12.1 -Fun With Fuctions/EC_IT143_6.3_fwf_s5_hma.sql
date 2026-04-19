
DROP FUNCTION IF EXISTS dbo.udf_parse_first_name;
GO

CREATE FUNCTION [dbo].[udf_parse_first_name]
(
    @v_combined_name AS VARCHAR(500)
)
RETURNS VARCHAR(100)

AS


/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwf_s5_hma
PURPOSE: Parse First Name from combined name..

MODIFICATION LOG:
Ver      Date        Author        Description 
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     04/18/2026    HMA        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Adapted from the following:
https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
******************************************************************************************************************/

-- Q1: What should go here?
-- A1: Question goes on the previous line, intoduction to the answer goes on this line...

BEGIN

    DECLARE @v_first_name AS VARCHAR(100);

    SET @v_first_name = LEFT(@v_combined_name,
                             CHARINDEX(' ', @v_combined_name + ' ') - 1);

    RETURN @v_first_name;

END;
GO

SELECT GETDATE() AS my_date;