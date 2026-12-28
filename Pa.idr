module Pa
import Data.String


rewr : String -> String
rewr a = let
    ar : List Char
    ar = unpack a

    strchr : String -> Maybe Char
    strchr s = case unpack s of
                    (s :: []) => Just s
                    _ => Nothing

    f : String -> List Char -> String
    f m [] = ""
    f m (x :: xs) = ?tmp
  in
    f " o " ar


lctochar : List Char -> Char
lctochar (a :: _) = a
lctochar [] = '0'

mutual
  total
  er' : Nat -> List Char -> String
  er' n (a :: as) = " "
                    ++ show n
                    ++ "->"
                    ++ singleton a
                    ++ er' (n + 1) as
  er' n [] = ""

  total
  er : List Char -> String
  er (a :: as) = show (the Nat 0)
                 ++ "->"
                 ++ singleton a
                 ++ er' 1 as
  er [] = ""
