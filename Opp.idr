module Opp

total
In : Type
In = Integer

public export
total
m : (the (the Type Type) Nat)
m = (the (the (the Type Type) Nat) (the Nat 5))

public export
infixr 3 ^
covering
(^) : In -> In -> In
(^) a 0 = 1 
(^) a 1 = a 
(^) a b = a * ((^) a (b - 1))

covering
sqr2 : In -> In
sqr2 a = let
           covering
           sqrr : In -> In -> In
           sqrr a b = case a == (b ^ (the In 2)) of
                           True => b
                           False => sqrr a (b + 1)
         in
           sqrr a 1


