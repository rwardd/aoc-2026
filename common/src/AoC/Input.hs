module AoC.Input (readInput) where

import System.Environment (getArgs)

-- | Reads the file named by the first CLI argument, defaulting to input.txt.
readInput :: IO String
readInput = do
    args <- getArgs
    let path = case args of
            (p : _) -> p
            [] -> "input.txt"
    readFile path
