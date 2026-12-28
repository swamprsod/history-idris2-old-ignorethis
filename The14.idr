module The14
import Data.String

data Mtx22 = M Integer Integer Integer Integer
fmx : Mtx22
fmx = M (0 - 6) 2 (0 - 3) 4

isnegh : Integer -> String
isnegh x = if x < 0 then show x else (" " ++ show x)
implementation Show Mtx22 where
  show (M a b c d) = "[" ++ isnegh a ++ " ," ++ isnegh b ++ " ]\n[" ++ isnegh c ++ " ," ++ isnegh d ++ " ]"

msum : Mtx22 -> (Mtx22 -> Mtx22)
msum (M a b c d) (M a0 b0 c0 d0) = (M (a + a0) (b + b0) (c + c0) (d + d0))

mmul : Mtx22 -> (Mtx22 -> Mtx22)
mmul (M a b c d) (M a0 b0 c0 d0) = (M (a * a0) (b * b0) (c * c0) (d * d0))

pars : String -> Maybe Integer
pars x = parseInteger x

main : IO ()
main = do
  line <- getLine
  case pars line of
       Nothing => putStrLn "?? wah"
       Just a => putStrLn (show a)

ee : IO ()
ee = putStrLn "test"
