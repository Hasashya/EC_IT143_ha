

-- Q: How to extract last name from Contact Name?
-- A: Use RIGHT(), LEN(), and CHARINDEX() to get everything after the first space

-- Final combined view using both functions
SELECT   t.CustomerID
       , t.CustomerName
       , t.ContactName
       , dbo.udf_parse_first_name(t.ContactName) AS ContactName_first_name
       , dbo.udf_parse_last_name(t.ContactName)  AS ContactName_last_name
       , t.Address
       , t.City
       , t.Country

  FROM   dbo.t_w3_schools_customers AS t
 ORDER BY 3;