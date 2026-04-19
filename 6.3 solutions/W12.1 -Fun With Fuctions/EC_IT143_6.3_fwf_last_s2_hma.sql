
-- Q: How to extract last name from Contact Name?

-- A: Well, here is your problem...
-- CustomerName = Alejandra Camino -> Camino

-- Step 1: The last name is everything to the RIGHT of the first space
-- Step 2: Use RIGHT() and LEN() combined with CHARINDEX()