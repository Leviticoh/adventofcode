module Main where

allzero :: (Integral a) => [a] -> Bool
allzero = foldl (\acc x -> acc && (x == 0)) True

interpol :: (Integral a) => [a] -> [[a]]
interpol l@(h:t)
    | allzero l = []
    | otherwise = let
        _:line = reverse $ foldl (\acc x -> (x - sum acc):acc) [h] t
        in
        l : interpol line

predict :: (Integral a) => [[a]] -> [a]
predict pole = foldl (\acc@(h:t) x@(xh:xt) -> (xh+h):acc) [0] $ map reverse $ reverse pole

res :: String -> Int
res = head . predict . interpol . map (\x -> (read x :: Int)) . words

main :: IO ()
main = do
    tut <- getContents
    print . sum . map res $ lines tut
