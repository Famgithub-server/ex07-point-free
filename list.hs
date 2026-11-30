join :: ([a], [a]) -> [a]
join ([], b) = b
join ((a : as), b) = a : join (as, b)

rev :: [a] -> [a]
rev [] = []
rev (a : as) = join (rev as, [a])

-- how long does join take?
-- O(m)

-- how long does your rev take to compute the reverse of a list
-- O(n^2)
-- ในแต่ละครั้งจะเรียก rev พร้อมกับดึงออกไป 1 ตัว ทำให้เป็นจำนวน n ครั้งและเรียก rev n-1 ครั้ง ทำให้เป็น  O(n^2)
--
-- are you satisfied with the running time?
-- ไม่, ใช้ : เพื่อเอามาต่อข้างหน้าแทน ทำให้เป็น O(n)

fib :: (Integral a) => a -> a
fib n
  | n == 0 = 0
  | n == 1 = 1
  | n > 1 = fib (n - 1) + fib (n - 2)
  | otherwise = error "Invalid number"

-- what's the type of your fib?
-- fib :: (Integral a) => a -> a

-- how long does your fib take to compute fib n?
-- O(2^n)
-- หาได้ค่า fib(n) จาก fib(n-1) + fib(n-2) และจาก fib(n-1) จาก fib(n-2) + fib(n-3)
-- ทำให้เป็นแบบทวีคูณเรื่อยๆ จึงเป็น O(2^n)

-- are you satisfied with the running time?
-- ไม่, O(2^n) ใช้เวลานานเกินไป ทำ infinite list คล้ายๆใน slide
