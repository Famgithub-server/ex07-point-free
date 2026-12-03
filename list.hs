list_map :: (t -> a) -> [t] -> [a]
list_map _ [] = []
list_map f (x : xs) = f x : list_map f xs

-- what's the type of list_map?
-- list_map :: (t -> a) -> [t] -> [a]

-- test cases for list_map

-- list_map odd [1,2,3,4,5]
-- [True,False,True,False,True]

-- list_map even [1,2,3,4,5]
-- [False,True,False,True,False]

-- list_map (*5) [3..10]
-- [15,20,25,30,35,40,45,50]

-- can you use tail recursion?
list_map' :: (t -> a) -> [t] -> [a]
list_map' _ [] = []
list_map' f x = list_map_aux f x []
  where
    list_map_aux :: (t -> a) -> [t] -> [a] -> [a]
    list_map_aux _ [] y = rev' y
    list_map_aux f (x : xs) y = list_map_aux f xs (f x : y)

zipper :: [a] -> [b] -> [(a, b)]
zipper [] _ = []
zipper _ [] = []
zipper x y = aux x y []
  where
    aux :: [a] -> [b] -> [(a, b)] -> [(a, b)]
    aux [] _ res = rev' res
    aux _ [] res = rev' res
    aux (x : xs) (y : ys) res = aux xs ys ((x, y) : res)

fibs :: [Integer]
fibs = 0 : 1 : zipWith (+) fibs (tail_ fibs)

-- helper
tail_ :: [t] -> [t]
tail_ [] = []
tail_ (x : xs) = xs

rev' :: [a] -> [a]
rev' [] = []
rev' (x : xs) = aux xs [x]
  where
    aux :: [a] -> [a] -> [a]
    aux [] res = res
    aux (x : xs) res = aux xs (x : res)
