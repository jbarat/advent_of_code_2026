import 'dart:io';

List<String> readInputFileOneItemPerRow(String path) {
  final input = File('lib/$path').readAsStringSync();

  final lines = input.split('\n').map((line) => line.trim()).toList();
  return lines;
}

List<String> readInputFileOneCharacter(String path) {
  final input = File('lib/$path').readAsStringSync().trim();

  final characters = input.split('');

  return characters;
}

Map<int, Map<int, String>> readInputFileAsMap(String path) {
  final input = File('lib/$path').readAsStringSync();

  final rows = input.split('\n')..removeWhere((element) => element.isEmpty);

  final map = <int, Map<int, String>>{};

  for (int i = 0; i < rows.length; i++) {
    var row = rows[i];
    map.putIfAbsent(i, () => {});

    final rowItems = row.split("").toList();
    for (int j = 0; j < rowItems.length; j++) {
      map[i]![j] = rowItems[j];
    }
  }

  return map;
}
