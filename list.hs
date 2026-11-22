zipper :: ([a], [b]) -> [(a, b)]
zipper (_, []) = []
zipper ([], _) = []
zipper (a : as, b : bs) = (a, b) : zipper (as, bs)

rev :: [a] -> [a]
rev [] = []
rev (a : as) = rev as ++ [a]
