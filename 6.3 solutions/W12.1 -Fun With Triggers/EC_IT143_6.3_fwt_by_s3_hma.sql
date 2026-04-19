
-- Q: How to keep track of who last modified a record?

-- A: This works for the initial INSERT...
-- ALTER TABLE dbo.t_hello_world
-- ADD last_modified_by VARCHAR(50) DEFAULT SUSER_NAME();

-- Q2: How to keep track of who last modified a record on UPDATE?
-- A2: Maybe use an after update trigger with SUSER_NAME()?
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql
-- https://stackoverflow.com/questions/9522982/t-sql-trigger-update