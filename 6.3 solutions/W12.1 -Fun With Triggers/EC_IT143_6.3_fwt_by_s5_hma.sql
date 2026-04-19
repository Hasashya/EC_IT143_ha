
-- Q: How to keep track of who last modified a record?
-- A: Use an AFTER UPDATE trigger with SUSER_NAME()

-- Remove old test rows
DELETE FROM dbo.t_helo_world
 WHERE my_message IN ('Hello World2', 'Hello World3', 'Hello World4');

-- Load fresh test rows
INSERT INTO dbo.t_helo_world (my_message)
VALUES ('Hello World2'), ('Hello World3');

-- See current state
SELECT t.*
  FROM dbo.t_helo_world AS t;

-- Trigger an update
UPDATE dbo.t_helo_world
   SET my_message = 'Hello World4'
 WHERE my_message = 'Hello World3';

-- Verify last_modified_by and last_modified_date were updated
SELECT t.*
  FROM dbo.t_helo_world AS t;


