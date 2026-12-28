module Thee

public export
total
m : (the (the Type Type) Nat)
m = (the (the (the Type Type) Nat) (the Nat 5))

Tt : Nat -> Type
Tt 1 = Integer
Tt _ = Void

Tt' : Type -> Maybe Nat
Tt' Nat = Just 1
Tt' _ = Nothing

oo' : (0 o : Type) -> (1 _ : o) -> o
oo' = the 

d'' : {0 o' : Type} -> (o : o') -> the o' o = o
d'' x = Refl

d' : {0 o' : Type} -> (o : o') -> the o' o = o
d' x = Refl

j : Type -> Type
j = the (Type -> Type) id
