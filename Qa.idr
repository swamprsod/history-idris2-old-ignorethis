module Qa
import Data.String

data MaybeTuple =
    TT (Double , Double)
  | FT Double
  | Complexx String

implementation Show MaybeTuple where
  show (TT (a , b)) = show a ++ " , " ++ show b
  show (FT a) = show a
  show (Complexx a) = a

total
disroot : Double -> Double -> Double -> Double 
disroot a b c = (b * b) - 4.0 * a * c

total
solve : Double -> Double -> Double -> MaybeTuple
solve a b c = let
                d = disroot a b c
              in
                if d > 0.0 then let
                                  x0 : Double
                                  x0 = ((b * -1.0) + sqrt d) / (a * 2.0)
                                  x1 : Double
                                  x1 = ((b * -1.0) - sqrt d) / (a * 2.0)
                                in
                                  TT (x0 , x1)
                                else if d == 0.0 then let
                                                        x0 : Double
                                                        x0 = (b * -1.0) / (2.0 * a) 
                                                      in
                                                        FT x0
                                                      else Complexx "complex"

total
paI : Maybe Double -> Double
paI x = do
  case x of
       Nothing => 0
       Just a  => a
meow : IO ()
meow = do
  putStr "ax^2 + bx + c = 0 , a /= 0\na = "
  a <- getLine
  putStr "b = "
  b <- getLine
  putStr "c = "
  c <- getLine
  putStrLn (show
            (solve
             (paI (parseDouble a))
             (paI (parseDouble b))
             (paI (parseDouble c))))
