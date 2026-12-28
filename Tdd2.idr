module Tdd2

data Listt : Type -> Type where
  Nill : Listt a
  Cons : a -> Listt a -> Listt a

data MaybeTwo : Type -> Type -> Type where
  Just1 : MaybeTwo a b -> MaybeTwo a b
  Just2 : MaybeTwo a b -> MaybeTwo a b

a : MaybeTwo () Nat

fun : MaybeTwo () Nat -> String
fun a = do
  case a of
       Just1 => "1"
       Just2 => "2"
