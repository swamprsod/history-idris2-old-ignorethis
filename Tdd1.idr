module Tdd1

data Listt : Type -> Type where
  Nill : Listt a
  Cons : a -> Listt a -> Listt a

li : Listt String
li = Cons "a" (Cons "jj" (Cons "12" Nill))

liN : Listt Nat
liN = Cons 1 (Cons 2 (Cons 3 Nill))

li0 : Listt _
li0 = Nill

total
llen : Listt a -> Nat
llen ll = let
            lttlen : ((Listt a) , Nat) -> Nat
            lttlen (a , b) = case a of
                                  Nill => b
                                  Cons _ b' => lttlen (b' , (b + 1))
          in
            lttlen (ll , 0)
total
lsum : Num a => Listt a -> a
lsum ll = let
            lttsum : ( (Listt a) , a ) -> a
            lttsum (a , b) = case a of
                                  Nill => b
                                  Cons a' b' => lttsum ( b' , (b + a') )
          in
            lttsum (ll , 0)
total
lmap : (a -> b) -> (Listt a) -> Listt b
lmap fun a' = case a' of
                     Nill => Nill
                     Cons n' n0' => Cons (fun n') (lmap fun n0')


total
map : (a -> b) -> List a -> List b
map aa [] = []
map aa (x :: y) = aa x :: map aa y

main : IO ()                 
