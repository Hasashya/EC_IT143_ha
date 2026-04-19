
DROP FUNCTION IF EXISTS dbo.udf_parse_last_name;
GO

CREATE FUNCTION [dbo].[udf_parse_last_name]
(
    @v_combined_name AS VARCHAR(500)
)
RETURNS VARCHAR(100)

AS

/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwf_last_s5_hma
PURPOSE: Parse First Name from combined name..

MODIFICATION LOG:
Ver      Date        Author        Description 
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     04/18/2026    HMA        1. Built this script for EC IT143


RUNTIME: 
Xm Xs

NOTES: 
Adapted from the following:
https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
******************************************************************************************************************/

-- Q: How to extract first name from Contact Name?
-- A: Well, here is our problem...
-- CustomerName = Alejandra Camino -> Alejandra

BEGIN

    DECLARE @v_last_name AS VARCHAR(100);

    SET @v_last_name = RIGHT(@v_combined_name,
                             LEN(@v_combined_name) - CHARINDEX(' ', @v_combined_name));

    RETURN @v_last_name;

END;
GO

SELECT GETDATE() AS my_date;