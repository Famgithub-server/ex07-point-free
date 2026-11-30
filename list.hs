join :: ([a], [a]) -> [a]
join ([], b) = b
join ((a : as), b) = a : join (as, b)

rev :: [a] -> [a]
rev [] = []
rev (a : as) = join (rev as, [a])

-- how long does join take?
-- O(n)

-- how long does your rev take to compute the reverse of a list
-- O(n^2)

-- are you satisfied with the running time?
-- No,

fib :: (Num t1, Num t2, Ord t1) => t1 -> t2
fib n
  | n == 0 = 0
  | n == 1 = 1
  | n > 1 = fib (n - 1) + fib (n - 2)
  | otherwise = error "Invalid number"

-- what's the type of your fib?
-- fib :: (Num t1, Num t2, Ord t1) => t1 -> t2

-- how long does your fib take to compute fib n?
-- O(2^n)

-- are you satisfied with the running time?
-- No,
