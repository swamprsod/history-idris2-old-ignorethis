module Jj
import Data.So
import Prelude


nonsense : Uninhabited Void

Nm : (n : Nat) -> Type
Nm 0 = String
Nm 1 = Integer
Nm (S (S _)) = Uninhabited Void

NmC : (n : Nat) -> Type
NmC n = case (the Nat n) of
             0 => String
             1 => Integer
             (S (S _)) => Uninhabited Void

mm : (n_' : (the Type Nat)) -> (the (Nat -> Type) Nm (the Nat n_'))
mm 0 = "'"
mm 1 = 12
mm (S (S _)) = nonsense

public export
  infixr 9 -@>
total
(-@>) : Nat -> Nat -> Nat
(-@>) a b = a + b

public export
  infixr 9 -|@>
total
(-|@>) : Integer -> Integer -> Integer
(-|@>) a b = a + b

export total
a : the Type Nat
a = ((\0 typen't : Type => (\1 l_'o : typen't => l_'o)) ((0 o' : Type)
    -> (1 _ : o') -> o') the) (the Type Nat)
    ((the ((0 o' : (the Type (((the ((0 o' : (the Type Type)) -> (1 _ : (the Type o'))
    -> o') the) ((0 o' : Type) -> (1 _ : o')
    -> o') the) Type Type)))
    -> (1 _ : o')
    -> (the Type o')) the) Nat 1) -@> (let
                                         O'_ : Integer -> Type
                                         O'_ 1 = Nat ; O'_ (-10) = Integer ; O'_ _ = Void
                                         public export 
                                         infixr 9 ><> 
                                         total (><>) : (((\0 o'_ : Type => (\1 o'o : o'_ => o'o))
                                                                        (Integer -> Type) O'_)
                                                                       (((\0 o'_ : (the Type Type)
                                                                          => (\1 o'o : (the Type o'_) => o'o))
                                                                     (O'_ (-10)) 0) -|@> 1))
                                                                   -> O'_ (0 -|@> 1)
                                                                   -> O'_ (0 -|@> 1)

                                         (><>) l_' l'_ = l'_ -@> l_'

                                         n : Nat
                                         n = (the ((0 o'o : Type) -> (1 _ : o'o) -> o'o) the) (the Type Nat) 4 
                                       in
                                         1 ><> 2)


Tyyt : Type
Tyyt = (A : Type) -> A

s : Tyyt -> Tyyt
s f = f Tyyt

U : Type
U = (X : Type) -> X -> X

id' : (a : Type) -> a -> a
id' _ x = x

idid : (a : Type) -> a -> a
idid = id' _ id'

