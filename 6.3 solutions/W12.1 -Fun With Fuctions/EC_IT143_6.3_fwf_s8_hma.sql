

-- Q: How to extract first name from Contact Name?
-- A: Use LEFT() and CHARINDEX() to get everything before the first space

-- Q2: How to extract last name from Contact Name?
-- CustomerName = Alejandra Camino -> Camino

SELECT   t.ContactName
       , dbo.udf_parse_first_name(t.ContactName)                     
       AS first_name
       , '' AS ContactName_last_name  
       
       -- How to extract last name from Contact Name?
  FROM   dbo.t_w3_schools_customers AS t
 ORDER BY 3;