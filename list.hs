join :: ([a], [a]) -> [a]
join (a, []) = a
join ([], b) = b
join ((a : as), b) = a : join (as, b)

zipper :: ([a], [b]) -> [(a, b)]
zipper (_, []) = []
zipper ([], _) = []
zipper (a : as, b : bs) = (a, b) : zipper (as, bs)

rev :: [a] -> [a]
rev [] = []
rev (a : as) = join (rev as, [a])
