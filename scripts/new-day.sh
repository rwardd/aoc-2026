if [ $# -ne 1 ] || ! [[ $1 =~ ^[0-9]+$ ]]; then
    echo "usage: new-day <number>" >&2
    exit 1
fi

root=$PWD
until [ -f "$root/cabal.project" ]; do
    if [ "$root" = / ]; then
        echo "new-day: no cabal.project found above $PWD" >&2
        exit 1
    fi
    root=$(dirname "$root")
done

name="day$((10#$1))"
dir="$root/$name"
if [ -e "$dir" ]; then
    echo "new-day: $dir already exists" >&2
    exit 1
fi

mkdir "$dir"

cat >"$dir/$name.cabal" <<EOF
cabal-version: 3.0
name:          $name
version:       0.1.0.0
build-type:    Simple

executable $name
  main-is:          Main.hs
  build-depends:    base, common
  default-language: GHC2024
  ghc-options:      -Wall -O2
EOF

cat >"$dir/Main.hs" <<'EOF'
module Main (main) where

import AoC.Input (readInput)

main :: IO ()
main = do
    input <- readInput
    putStrLn $ "Part 1: " <> show (part1 input)
    putStrLn $ "Part 2: " <> show (part2 input)

part1 :: String -> Int
part1 _ = 0

part2 :: String -> Int
part2 _ = 0
EOF

echo "created $dir"
