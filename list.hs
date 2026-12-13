-- write this function in point-free style
-- contains1 = any . (<)

-- contains2 = flip (any . (<))

len_comp :: (Num a) => [t] -> a
len_comp x = sum [1 | _ <- x]

-- rewrite [(x,y) | x <- [2,3,5], y <- [1,2,4], even $ x+y] without using list comprehension
-- filter (even . uncurry (+)) (concat (map (flip map [1, 2, 4]) (map (,) [2, 3, 5])))
