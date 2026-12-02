import 'dart:io';

int solve() {
  final unparsed = File('data/day1.txt').readAsLinesSync();
  final numbers = unparsed.map((s) => int.parse(s));
  final results = <int, int>{};

  for (final n in numbers) {
    results[n] = (results[n] ?? 0) + 1;
  }

  final entries = [...results.entries];
  entries.sort(((a, b) => b.value.compareTo(a.value)));

  return entries[0].key * entries[1].key * entries[2].key;
}