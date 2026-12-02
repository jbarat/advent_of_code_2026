import 'dart:io';

List<String> readInputFile(String path) {
  final input = File('lib/$path').readAsStringSync();

  final lines = input.split('\n').map((line) => line.trim()).toList();
  return lines;
}
