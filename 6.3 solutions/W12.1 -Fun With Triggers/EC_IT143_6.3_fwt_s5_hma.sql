
-- Q: How to keep track of when a record was last modified?
-- A2: Maybe use an after update trigger

-- Q3: Did it work?
-- A3: Well, lets see...yup

-- Remove stuff if it is already there
DELETE FROM dbo.t_helo_world
 WHERE my_message IN ('Hello World2', 'Hello World3', 'Hello World4');

-- Load test rows
INSERT INTO dbo.t_helo_world (my_message)
VALUES ('Hello World2'), ('Hello World3');

-- See if the trigger worked
SELECT t.*
  FROM dbo.t_helo_world AS t;

-- Try it again
UPDATE dbo.t_helo_world
   SET my_message = 'Hello World4'
 WHERE my_message = 'Hello World3';

-- See if the trigger worked
SELECT t.*
  FROM dbo.t_helo_world AS t;