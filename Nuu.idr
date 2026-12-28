module Nuu

data Listt =
    Nill
  | Cons String Listt

li : Listt
li = Cons "a" (Cons "0" (Cons "b" Nill))

implementation Show Listt where
  show Nill = ""
  show (Cons a a0) = a ++ show a0

meow : IO ()
meow = putStrLn (show li)

