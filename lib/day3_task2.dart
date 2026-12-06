import 'dart:io';
import 'dart:typed_data';

class Map(final int height, final int width) {
  Uint8List buffer = Uint8List(
    (height * width ~/ 8) + ((height * width % 8) != 0 ? 1 : 0),
  );

  Map.square(int height) : this(height, height);

  bool get(int row, int col) {
    final cell = (row * width + col) ~/ 8;
    final shift = (row * width + col) % 8;

    return (buffer[cell] >> shift) & 1 == 1;
  }

  void set(int row, int col, bool value) {
    final cell = (row * width + col) ~/ 8;
    final shift = (row * width + col) % 8;

    final mask = value ? (1 << shift) : ~(1 << shift);
    buffer[cell] = value ? buffer[cell] ^ mask : buffer[cell] & mask;
  }

  @override
  String toString() {
    String result = "";

    for (int y = 0; y < height; y += 1) {
      for (int x = 0; x < width; x += 1) {
        result += get(y, x) ? "#" : ".";
      }
      result += "\n";
    }

    return result;
  }
}

int solve() {
  final unparsed = File('data/day3.txt').readAsLinesSync();
  final map = Map.square(unparsed.length);

  for (final (y, row) in unparsed.indexed) {
    for (final (x, cell) in row.runes.indexed) {
      map.set(y, x, cell == 35);
    }
  }

  int counter = 0;

  for (int size = 1; size < map.height; size += 1) {
    final bound = map.height - size;

    for (int y = 0; y < bound; y += 1) {
      for (int x = 0; x < bound; x += 1) {
        for (int d = 0; d < size; d += 1) {
          counter +=
                  map.get(y + size * 0 + d * 0, x + size * 0 + d * 1) &&
                  map.get(y + size * 0 + d * 1, x + size * 1 + d * 0) &&
                  map.get(y + size * 1 - d * 0, x + size * 1 - d * 1) &&
                  map.get(y + size * 1 - d * 1, x + size * 0 - d * 0)
              ? 1
              : 0;
        }
      }
    }
  }

  return counter;
}
