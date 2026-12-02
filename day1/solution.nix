let
  lib = (import <nixpkgs> {}).lib;
  lines = map lib.toInt (lib.filter (l: l != "")
    (lib.splitString "\n" (builtins.readFile ./input.txt)));
  histogram = lib.foldl' (counts: n:
    counts // { "${toString n}" = (counts."${toString n}" or 0) + 1; }
  ) {} lines;

  entries = lib.mapAttrsToList (name: value: { inherit name value; }) histogram;
  top3 = lib.map (x: x.name) (lib.take 3 (builtins.sort (a: b: a.value > b.value) entries));
  part1 = lib.foldl' (acc: x: acc * lib.toInt x) 1 top3;

  lowest3 = lib.map (x: x.name) (lib.take 3 (builtins.sort (a: b: a.value < b.value) entries));
  part2 = lib.foldl' (acc: x: acc * lib.toInt x) 1 lowest3;
in {
  inherit part1 part2;
}
