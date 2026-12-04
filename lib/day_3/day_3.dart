import 'package:advent_of_code_2026/input_reader.dart';

int part1(String inputPath) {
  final input = readInputFileAsMap(inputPath);

  var foundSquares = 0;
  for (int i = 0; i < input.length; i++) {
    for (int j = 0; j < input.length; j++) {
      final topLeftCorner = input[i]![j];
      if (topLeftCorner == "#") {
        foundSquares += _findSquares(input, i, j);
      }
    }
  }
  return foundSquares;
}

int _findSquares(
  Map<int, Map<int, String>> input,
  int topLeftCornerX,
  int topLeftCornerY,
) {
  var foundSquares = 0;
  for (int i = topLeftCornerX + 1; i < input.length; i++) {
    final isRightCorner = input[i]![topLeftCornerY] == "#";

    if (isRightCorner) {
      final size = i - topLeftCornerX;
      if (size + topLeftCornerY <= input.length &&
          input[i]![topLeftCornerY + size] == "#" &&
          input[topLeftCornerX]![topLeftCornerY + size] == "#") {
        foundSquares += 1;
      }
    }
  }

  return foundSquares;
}

int part2(String inputPath) {
  final input = readInputFileAsMap(inputPath);

  var foundSquares = 0;
  for (int i = 0; i < input.length; i++) {
    for (int j = 0; j < input.length; j++) {
      print("i:$i j:$j size:${input.length}");
      final topLeftCorner = input[i]![j];
      if (topLeftCorner == "#") {
        foundSquares += _findRotatedSquares(input, i, j);
      }
    }
  }
  return foundSquares;
}

int _findRotatedSquares(
  Map<int, Map<int, String>> input,
  int topLeftCornerX,
  int topLeftCornerY,
) {
  final topLeftCorner = [topLeftCornerX, topLeftCornerY];
  var foundSquares = <String>{};

  for (var squareSize = 1; squareSize <= input.length; squareSize++) {
    for (var xShift = 1; xShift < squareSize; xShift++) {
      final remainingSize = squareSize - xShift;
      for (var yShift = 0; yShift < remainingSize; yShift++) {
        final topRightCorner = [
          topLeftCornerX + xShift,
          topLeftCornerY + yShift,
        ];

        final bottomLeftCorner = [
          topLeftCornerX - yShift,
          topLeftCornerY + xShift,
        ];

        final bottomRightCorner = [
          topLeftCornerX - yShift + xShift,
          topLeftCornerY + xShift + yShift,
        ];

        if (isCorner(input, topRightCorner[0], topRightCorner[1]) &&
            isCorner(input, bottomLeftCorner[0], bottomLeftCorner[1]) &&
            isCorner(input, bottomRightCorner[0], bottomRightCorner[1])) {
          _helperPrint(
            input,
            topLeftCorner,
            topRightCorner,
            bottomLeftCorner,
            bottomRightCorner,
          );

          final corners = [
            topLeftCorner,
            topRightCorner,
            bottomLeftCorner,
            bottomRightCorner,
          ];

          corners.sort((a, b) {
            if (a[0] < b[0]) {
              return -1;
            }
            if (a[1] < b[1]) {
              return -1;
            }
            if (a[0] > b[0]) {
              return 1;
            }
            if (a[1] > b[1]) {
              return 1;
            }

            return 0;
          });

          foundSquares.add(corners.join());
        }
      }
    }
  }

  return foundSquares.length;
}

void _helperPrint(
  Map<int, Map<int, String>> input,
  List<int> topLeftCorner,
  List<int> topRightCorner,
  List<int> bottomLeftCorner,
  List<int> bottomRightCorner,
) {
  var toPrint = "";
  for (var a = 0; a < input.length; a++) {
    for (var b = 0; b < input.length; b++) {
      if ((topLeftCorner[0] == a && topLeftCorner[1] == b) ||
          (topRightCorner[0] == a && topRightCorner[1] == b) ||
          (bottomLeftCorner[0] == a && bottomLeftCorner[1] == b) ||
          (bottomRightCorner[0] == a && bottomRightCorner[1] == b)) {
        toPrint += "#";
      } else {
        toPrint += ".";
      }
    }
    toPrint += "\n";
  }

  print(toPrint);
}

bool isCorner(Map<int, Map<int, String>> input, int x, int y) {
  if (input.containsKey(x) && input[x]!.containsKey(y)) {
    return input[x]![y] == "#";
  } else {
    return false;
  }
}
