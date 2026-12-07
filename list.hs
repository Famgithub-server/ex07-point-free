filter_concat :: ([t] -> Bool) -> [[t]] -> [t]
filter_concat _ [] = []
filter_concat p (x : xs) = if p x then x ++ filter_concat p xs else filter_concat p xs

-- what's the type of filter_concat?
-- filter_concat :: ([t] -> Bool) -> [[t]] -> [t]

-- can you avoid recursion in your definition?
-- Yes, by using functions in Prelude such as

filter_concat' :: ([t] -> Bool) -> [[t]] -> [t]
filter_concat' _ [] = []
filter_concat' p x = concat $ filter p x

take_while :: (t -> Bool) -> [t] -> [t]
take_while _ [] = []
take_while p (s : ss) = if p s then s : take_while p ss else []

-- what's the type of take_while?
-- take_while :: (t -> Bool) -> [t] -> [t]

-- rewrite (\l -> length l < 3) as an anonymous function without using lambda expressions (< 3) . length
-- (<3) . length

-- what's the type of your answer?
-- (<3) . length :: Foldable t => t a -> Bool
