import 'package:advent_of_code_2026/input_reader.dart';

int part1(String inputPath) {
  List<MapEntry<int, int>> sortedIds = sortInput(inputPath);

  final first = sortedIds[0].key;
  final second = sortedIds[1].key;
  final third = sortedIds[2].key;

  return first * second * third;
}

int part2(String inputPath) {
  List<MapEntry<int, int>> sortedIds = sortInput(inputPath);

  final first = sortedIds[sortedIds.length - 1].key;
  final second = sortedIds[sortedIds.length - 2].key;
  final third = sortedIds[sortedIds.length - 3].key;

  return first * second * third;
}

List<MapEntry<int, int>> sortInput(String inputPath) {
  final input = readInputFileOneItemPerRow(inputPath);

  final idMap = <int, int>{};

  input.map((idString) => int.parse(idString)).forEach((id) {
    idMap[id] = idMap[id] != null ? idMap[id]! + 1 : 0;
  });

  final sortedIds = idMap.entries.toList()
    ..sort((first, second) => second.value.compareTo(first.value));
  return sortedIds;
}
