{
  description = "Advent of Code in Haskell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs:
        let
          hs = pkgs.haskellPackages;
          newDay = pkgs.writeShellApplication {
            name = "new-day";
            text = builtins.readFile ./scripts/new-day.sh;
          };
        in {
          default = pkgs.mkShell {
            packages = [
              hs.ghc
              hs.cabal-install
              hs.haskell-language-server
              hs.hlint
              hs.fourmolu
              hs.ghcid
              pkgs.zlib
              newDay
            ];
          };
        });
    };
}
