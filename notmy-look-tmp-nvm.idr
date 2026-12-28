module Main
 
import Data.List
import System
 
mergeL : List Int -> List Int -> List Int
mergeL [] ys = ys
mergeL xs [] = xs
mergeL (x::xs) (y::ys) =
  if x <= y then x :: mergeL xs (y::ys)
            else y :: mergeL (x::xs) ys
 
half : Nat -> Nat
half Z = Z
half (S Z) = Z
half (S (S k)) = S (half k)
 
msort : List Int -> List Int
msort [] = []
msort [x] = [x]
msort xs =
  let h = half (length xs)
  in mergeL (msort (take h xs)) (msort (drop h xs))
 
lcg : Int -> Int
lcg x = (x * 1103515245 + 12345) `mod` 2147483648
 
gen : Int -> Int -> List Int -> List Int
gen n s acc =
  if n == 0 then acc
  else let s' = lcg s in gen (n - 1) s' (s' :: acc)
 
checksum : List Int -> Int
checksum = foldl (\a, x => (a * 31 + x) `mod` 1000000007) 7
 
benchMsort : Int -> Int
benchMsort n = checksum (msort (gen n 42 []))
 
safe : Int -> Int -> List Int -> Bool
safe _ _ [] = True
safe q d (c::cs) = q /= c && q /= c + d && q /= c - d && safe q (d + 1) cs
 
place : Int -> Int -> List Int -> Int
place n k qs =
  if k == n then 1 else tryQ 0
  where
    tryQ : Int -> Int
    tryQ q =
      if q >= n then 0
      else (if safe q 1 qs then place n (k + 1) (q :: qs) else 0) + tryQ (q + 1)
 
fib : Int -> Int
fib n = if n < 2 then n else fib (n - 1) + fib (n - 2)
 
collatzLen : Int -> Int -> Int
collatzLen n acc =
  if n == 1 then acc
  else if n `mod` 2 == 0 then collatzLen (n `div` 2) (acc + 1)
  else collatzLen (3 * n + 1) (acc + 1)
 
collatzBest : Int -> Int -> Int -> Int -> Int
collatzBest i lim best bestLen =
  if i > lim then best
  else let l = collatzLen i 0
       in if l > bestLen then collatzBest (i + 1) lim i l
                         else collatzBest (i + 1) lim best bestLen
 
main : IO ()
main = do
  args <- getArgs
  case args of
    [_, "msort"]   => printLn (benchMsort 200000)
    [_, "queens"]  => printLn (place 10 0 [])
    [_, "fib"]     => printLn (fib 32)
    [_, "collatz"] => printLn (collatzBest 1 300000 1 0)
    _              => putStrLn "usage: main (msort|queens|fib|collatz)"

