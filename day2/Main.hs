module Main (main) where

import AoC.Input (readInput, trim)
import Data.List (elemIndex, sortOn)
import Data.Maybe (fromMaybe)

main :: IO ()
main = do
    input <- trim <$> readInput
    putStrLn $ "Part 1: " <> show (part1 input)
    putStrLn $ "Part 2: " <> show (part2 input)

waypoints :: String
waypoints = "roygbv"

idx :: Char -> Int
idx c = fromMaybe (error ("bad colour: " <> [c])) (elemIndex c waypoints)

traverseWaypoints :: String -> Int
traverseWaypoints str = sum [calcJump curr next | (curr, next) <- zip str (drop 1 str)]
  where
    calcJump curr next
        | curr == next = 6
        | otherwise = mod (idx next - idx curr + 6) 6

part1 :: String -> Int
part1 str = traverseWaypoints ('r' : str)

greedyWaypoints :: String
greedyWaypoints = "rvbgyo"

part2 :: String -> Int
part2 str = traverseWaypoints ('r' : (sortOn (`elemIndex` greedyWaypoints) str))
