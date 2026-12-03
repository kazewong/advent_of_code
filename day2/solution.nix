let
  lib = (import <nixpkgs> {}).lib;
  program = lib.dropEnd 1 (lib.stringToCharacters (builtins.readFile ./input.txt));
  # program = ["r" "o" "y" "g" "b" "v"];
  # program = [ "v" "b" "g" "y" "o" "r"];
  # program = ["o" "b" "b" "v" "b"];
  # program = ["v" "v" "v" "v" "v" "v"];
  waypoints = lib.stringToCharacters ("roygbv");

  modulo =  {a, b}: a - (b * (builtins.div a b));

  compute = { position, program_position, total_distance }:
    (if program_position >= lib.length program
     then total_distance
     else
       let
         wp = lib.elemAt waypoints (modulo { a = position + 1; b = 6; });
         shouldSkip = wp == lib.elemAt program program_position;
       in
       if shouldSkip
       then compute {
         position = position + 1;
         program_position = program_position + 1;
         total_distance = total_distance+ 1;
       }
       else compute {
         position = position + 1;
         program_position = program_position;
         total_distance = total_distance + 1;
       });
  part1 = compute {
    position = 0;
    program_position = 0;
    total_distance = 0;
  };

in {
  inherit part1;
}
