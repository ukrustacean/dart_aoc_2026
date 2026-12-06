import 'package:dart_aoc_2026/day1_task1.dart' as d1t1;
import 'package:dart_aoc_2026/day1_task2.dart' as d1t2;
import 'package:dart_aoc_2026/day2_task1.dart' as d2t1;
import 'package:dart_aoc_2026/day2_task2.dart' as d2t2;
import 'package:dart_aoc_2026/day3_task1.dart' as d3t1;
import 'package:dart_aoc_2026/day3_task2.dart' as d3t2;
import 'package:test/test.dart';

void main() {
  test('Day 1 Task 1', () {
    expect(d1t1.solve(), 485695285);
  });
  
  test('Day 1 Task 2', () {
    expect(d1t2.solve(), 104035328);
  });

  test('Day 2 Task 1', () {
    expect(d2t1.solve(), 3790);
  });

  test('Day 2 Task 2', () {
    expect(d2t2.solve(), 6409);
  });

  test('Day 3 Task 1', () {
    expect(d3t1.solve(), 290);
  });

  test('Day 3 Task 2', () {
    expect(d3t2.solve(), 1115);
  });
}
