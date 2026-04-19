
-- Q: How to keep track of when a record was last modified?

-- A: This works for the initial INSERT...


ALTER TABLE dbo.t_helo_world
ADD last_modified_date DATETIME DEFAULT GETDATE();

-- A2: Maybe use an after update trigger?