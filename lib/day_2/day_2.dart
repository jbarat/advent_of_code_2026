import 'package:advent_of_code_2026/input_reader.dart';

final route = "roygbv".split("");

int part1(String inputPath) {
  final input = readInputFileOneCharacter(inputPath);

  return _travelRoute(input);
}

int part2(String inputPath) {
  final input = readInputFileOneCharacter(inputPath);

  final buckets = {};

  for (var element in input) {
    buckets.putIfAbsent(element, () => 0);

    buckets[element] += 1;
  }

  var currentPosition = "r";
  var availableDestinations = buckets.keys.cast<String>().toList();

  final finalOrder = [];
  while (availableDestinations.isNotEmpty) {
    final furthestDestination = _furthestDestination(
      availableDestinations,
      currentPosition,
    );

    currentPosition = furthestDestination;
    finalOrder.add(furthestDestination);

    availableDestinations.remove(furthestDestination);
  }

  final finalRoute = finalOrder
      .expand((e) {
        return List.generate(buckets[e], (index) {
          return e;
        });
      })
      .cast<String>()
      .toList();

  return _travelRoute(finalRoute);
}

String _furthestDestination(
  List<String> availableDestinations,
  String currentPosition,
) {
  var furthestId = "";
  var furthestDistance = 0;

  for (var element in availableDestinations) {
    final distance = _distance(currentPosition, element);

    if (distance > furthestDistance) {
      furthestDistance = distance;
      furthestId = element;
    }
  }

  return furthestId;
}

int _travelRoute(List<String> input) {
  var currentPosition = "r";
  var travelCost = 0;
  for (var i = 0; i < input.length; i++) {
    final nextPosition = input[i];
    travelCost += _distance(currentPosition, nextPosition);
    currentPosition = nextPosition;
  }

  return travelCost;
}

int _distance(String currentPosition, String nextPosition) {
  var cursor = 0;
  var foundStartingPosition = false;
  var distance = 0;
  while (true) {
    var currentRoute = route[cursor];
    if (!foundStartingPosition && currentRoute == currentPosition) {
      foundStartingPosition = true;
    } else if (foundStartingPosition) {
      distance += 1;
      if (currentRoute == nextPosition) {
        return distance;
      }
    }
    cursor = _nextPosition(cursor);
  }
}

int _nextPosition(int currentCursor) {
  return currentCursor == 5 ? 0 : currentCursor + 1;
}
