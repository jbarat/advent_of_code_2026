import 'package:advent_of_code_2026/day_1/day_1.dart';
import 'package:test/test.dart';

void main() {
  group('part 1', () {
    test('input 1', () {
      expect(part1('day_1/input_1.txt'), 186276);
    });

    test('input 2', () {
      expect(part1('day_1/input_2.txt'), 64195560);
    });
  });

  group('part 2', () {
    test('input 1', () {
      expect(part2('day_1/input_1.txt'), 193050);
    });

    test('input 2', () {
      expect(part2('day_1/input_2.txt'), 294123312);
    });
  });
}
