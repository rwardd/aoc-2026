module Main (main) where

import AoC.Input (readInput)
import Data.List (sort, sortOn)
import Data.List.NonEmpty qualified as NE
import Data.Ord (Down (..))

main :: IO ()
main = do
    input <- readInput
    putStrLn $ "Part 1: " <> show (part1 input)
    putStrLn $ "Part 2: " <> show (part2 input)

part1 :: String -> Int
part1 str =
    let nums = map read (words str) :: [Int]
     in multiplyFirstThree (uniqueByFreq nums)

uniqueByFreq :: (Ord a) => [a] -> [a]
uniqueByFreq = map NE.head . sortOn (Down . length) . NE.group . sort

uniqueByLeast :: (Ord a) => [a] -> [a]
uniqueByLeast = map NE.head . sortOn length . NE.group . sort

multiplyFirstThree :: (Num a) => [a] -> a
multiplyFirstThree xs = product (take 3 xs)

part2 :: String -> Int
part2 str =
    let nums = map read (words str) :: [Int]
     in multiplyFirstThree (uniqueByLeast nums)
