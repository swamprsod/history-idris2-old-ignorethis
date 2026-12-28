module Aa

data Color = 
    Red
  | Green
  | Blue
showCo : Color -> String
showCo Red = "red"
showCo Green = "green"
showCo Blue = "blue"
meow : IO ()
meow = putStrLn (show (showCo Red))

