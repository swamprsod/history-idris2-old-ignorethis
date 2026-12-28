module Mm

In : Type
In = Integer

--data Bool : Type where
--  True : Bool
  --False : Bool

data Listt : Type -> Type where
  Nill : Listt a
  Cons : a -> Listt a -> Listt a

a : Listt In
a = Cons 1 (Cons 2 (Cons 3 Nill))

n : Listt In
n = Cons 1 (Cons 1 (Cons 3 (Cons 1 (Cons 2 (Cons 3 Nill)))))


mmap : (In -> In) -> Listt In -> Listt In
mmap a b = case b of
                Nill => b
                Cons v xs => Cons (a v) (mmap a xs)

cont : In -> Listt In -> Bool
cont n a = case a of
                Nill => False
                Cons x xs => case x == n of
                                  True => True
                                  False => cont n xs
-- not working
mutual
  nub : Listt In -> Listt In
  nub a = nub' (Cons 0 Nill) a

  nub' : Listt In -> Listt In -> Listt In
  nub' b a = case a of
                  Nill => Nill
                  Cons x xs => case cont x b of
                                    True => nub' b xs
                                    False => Cons x (nub' (Cons x b) xs)



