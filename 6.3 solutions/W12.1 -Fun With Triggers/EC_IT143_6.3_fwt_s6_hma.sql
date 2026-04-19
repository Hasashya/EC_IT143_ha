
-- Q: How to keep track of when a record was last modified?
-- A: Use an AFTER UPDATE trigger with GETDATE()

-- Q-next: How to keep track of who last modified a record?
-- A-next: This works for server user and the initial INSERT...

ALTER TABLE dbo.t_helo_world

ADD last_modified_by VARCHAR(50) DEFAULT SUSER_NAME();