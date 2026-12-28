module Fu
import Data.String

data Listt =
    Nill
  | Cons String Listt

implementation Show Listt where
  show Nill = ""
  show (Cons a a0) = a ++ show a0


li : Listt
li = Cons "a" (Cons "0" (Cons "b" Nill))

total
dd : (Integer -> Integer) -> Integer
dd f10 = f10 10

apply2 : (Integer -> Integer) -> Integer -> Integer
apply2 f b = f (f b)

applyN : (Integer -> Integer -> Integer) -> Integer -> Integer -> Integer -> Integer
applyN fun amo a b = if amo == 0 then a else applyN fun (amo - 1) (fun a b) b 

total
mul : Integer -> Integer -> Integer
mul a b = a * b

total
add : Integer -> Integer -> Integer
add a b = a + b

total
idd : Integer -> Integer -> Integer
idd a b = a

b : Integer
b = 2

parsCmd : String -> Maybe (Integer -> Integer -> Integer)
parsCmd "add" = Just add
parsCmd "mul" = Just mul
parsCmd _     = Nothing

parc2 : Maybe (Integer -> Integer -> Integer) -> (Integer -> Integer -> Integer)
parc2 (Just f) = f
parc2 Nothing  = idd


paI : Maybe Integer -> Integer
paI x = do
  case x of
       Nothing => 0
       Just a  => a




meow : IO ()
meow = do
  putStrLn "func"
  what <- getLine
  putStrLn "amount"
  amou <- getLine
  putStrLn "target L"
  to <- getLine
  putStrLn "target R"
  to2 <- getLine
  putStrLn (show (applyN (parc2 (parsCmd what)) (paI (parseInteger amou)) (paI (parseInteger to)) (paI (parseInteger to2))))
