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

  int current = 0;
  int distance = 0;

  for (final n in parsed) {
    var delta = eumod(n - current, 6);
    distance += delta == 0 ? 6 : delta;
    current = n;
  }

  return distance;
}
