module Wh

pplus : Nat -> (Nat -> Nat)
pplus x y = x + y
tplus : Nat -> Nat -> Nat -> Nat
tplus x y z = pplus (pplus x y) z

a : Nat
b : Nat

a = 3
b = (let a = (tplus (tplus 5 6 2) 1 2) in (pplus (a * 2) 2))
meow : IO ()
meow = putStrLn (show b ++ " " ++ show a)
