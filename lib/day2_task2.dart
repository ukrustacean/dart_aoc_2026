import 'dart:io';

int eumod(int a, int b) {
  return (a % b + b) % b;
}

int parse(int x) {
  return switch (x) {
    114 => 0,
    111 => 1,
    121 => 2,
    103 => 3,
     98 => 4,
    118 => 5,
    _ => throw 'unreachable',
  };
}

int solve() {
  final unparsed = File('data/day2.txt').readAsBytesSync();
  final parsed = unparsed.map(parse);

  var commands = [0, 0, 0, 0, 0, 0];

  for (final n in parsed) {
    commands[n] += 1;
  }

  return 6 * commands[0] +
      (5 + (commands[5] - 1) * 6) +
      (5 + (commands[4] - 1) * 6) +
      (5 + (commands[3] - 1) * 6) +
      (4 + (commands[1] - 1) * 6);
}
