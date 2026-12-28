module Funn

In : Type
In = Integer


fun : In -> In
fun 0 = 1
fun a = a + a

functional : (In -> In) -> In
functional a = a 1

fun' : ((In -> In) -> In) -> In
fun' a = a fun

functional' : (((In -> In) -> In) -> In) -> In
functional' a = a functional

fun'' : ((((In -> In) -> In) -> In) -> In) -> In
fun'' a = a fun'

fun_ : In -> (In -> In)
fun_ a = \x => x + a

n' : In -> In -> In -> In
n' j = \x => \y => j + y - x

Ab : String -> Type
Ab "a" = In
Ab _ = Void

j : Ab "a"
j = 3
