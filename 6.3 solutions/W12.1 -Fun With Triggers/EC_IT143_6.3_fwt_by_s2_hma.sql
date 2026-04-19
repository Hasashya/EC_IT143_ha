

-- Q: How to keep track of who last modified a record?

-- A: This works for the initial INSERT...

IF NOT EXISTS (
    SELECT 1
    FROM   INFORMATION_SCHEMA.COLUMNS
    WHERE  TABLE_NAME   = 't_helo_world'
      AND  COLUMN_NAME  = 'last_modified_by'
)
BEGIN
    ALTER TABLE dbo.t_helo_world
    ADD last_modified_by VARCHAR(50) DEFAULT SUSER_NAME();
END;
-- Q2: How to keep track of who last modified a record on UPDATE?
-- A2: Maybe use an after update trigger with SUSER_NAME()?
