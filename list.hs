zipper' :: [a] -> [b] -> [(a, b)]
zipper' _ [] = []
zipper' [] _ = []
zipper' (a : as) (b : bs) = (a, b) : zipper' as bs

-- type of zipper'
-- zipper' :: [a] -> [b] -> [(a, b)]
--
-- type of zipper' []
-- zipper' [] :: [b] -> [(a, b)]

fac :: Integer -> Integer
fac 0 = 1
fac n = n * fac (n - 1)

-- type of fac
-- fac :: Integer -> Integer
--
-- this code is not safe
--
-- when is it not safe?
-- 1) Negative integers -> Infinite recursion
-- 2) Large positive integers -> Stack Overflow
--
-- What should you do to make it safer?
-- Input Validation
