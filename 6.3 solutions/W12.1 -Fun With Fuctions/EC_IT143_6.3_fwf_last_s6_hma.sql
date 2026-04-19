
-- Q: How to extract last name from Contact Name?

SELECT   t.ContactName
       , RIGHT(t.ContactName,
               LEN(t.ContactName) - CHARINDEX(' ', t.ContactName)) 
               AS last_name
       , dbo.udf_parse_last_name(t.ContactName)                    
       AS last_name2
  FROM   dbo.t_w3_schools_customers AS t
 ORDER BY 1;