module Aaaaa

interface Shape a where
  area : a -> Double
  name : a -> String

record Square where
  constructor MkSquare
  px, py, w : Double

implementation Shape Square where
  area s = s.w * s.w
  name _ = "Square"

data ShAape : Type where
  Shpee : Shape a => a -> ShAape

printInfo : List ShAape -> IO ()
printInfo = traverse_ $ \(Shpee x) =>
  putStrLn $ name x ++ " | " ++ show (area x)

main : IO ()
main = printInfo [ Shpee (MkSquare 0.5 0.5 10.0) ]
