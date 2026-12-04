let
  lib = (import <nixpkgs> {}).lib;
  program = lib.dropEnd 1 (lib.stringToCharacters (builtins.readFile ./input.txt));
  # program = ["r" "o" "y" "g" "b" "v"];
  # program = [ "v" "b" "g" "y" "o" "r"];
  # program = ["o" "b" "b" "v" "b"];
  # program = ["v" "v" "v" "v" "v" "v"];
  waypoints = ["r" "o" "y" "g" "b" "v"];
  waypointMap = { "r" = 0; "o" = 1; "y" = 2; "g" = 3; "b" = 4; "v" = 5; };

  modulo = { a, b }: a - (b * (builtins.div a b));

  compute_part1 = { position, program_position, total_distance }:
    if program_position >= lib.length program
    then total_distance
    else
      let
        current_wp_index = modulo { a = position; b = 6; };
        target_char = lib.elemAt program program_position;
        target_index = waypointMap."${target_char}";
        distance = modulo { a = target_index - current_wp_index + 5; b = 6; } + 1;
      in
      compute_part1 {
        position = position + distance;
        program_position = program_position + 1;
        total_distance = total_distance + distance;
      };

  part1 = compute_part1 {
    position = 0;
    program_position = 0;
    total_distance = 0;
  };

  options = lib.foldl' (counts: n: counts // { "${toString n}" = (counts."${toString n}" or 0) + 1; }) {} program;

  part2 =
    let
      distance = from: to:
        modulo { a = waypointMap."${to}" - waypointMap."${from}" + 5; b = 6; } + 1;

      order = builtins.filter (c: options ? "${c}") [ "r" "v" "b" "g" "y" "o" ];

      step = { position, total_distance }: color: {
        position = color;
        total_distance = total_distance + distance position color + 6 * (options."${color}" - 1);
      };
    in
      (lib.foldl' step { position = "r"; total_distance = 0; } order).total_distance;
in {
  inherit part1 options part2;
}
