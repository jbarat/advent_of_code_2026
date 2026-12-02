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
