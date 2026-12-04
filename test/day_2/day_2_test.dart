import 'package:advent_of_code_2026/day_2/day_2.dart';
import 'package:test/test.dart';

void main() {
  group('part 1', () {
    test('input 1', () {
      expect(part1('day_2/inputs/input_1.txt'), 11);
    });

    test('input 2', () {
      expect(part1('day_2/inputs/input_2.txt'), 30);
    });

    test('input 3', () {
      expect(part1('day_2/inputs/input_3.txt'), 35);
    });

    test('puzzle', () {
      expect(part1('day_2/puzzle/input.txt'), 3856);
    });
  });

  group('part 2', () {
    test('input 5', () {
      expect(part2('day_2/inputs/input_5.txt'), 32);
    });

    test('input 6', () {
      expect(part2('day_2/inputs/input_6.txt'), 33);
    });

    test('input 7', () {
      expect(part2('day_2/inputs/input_7.txt'), 55);
    });

    test('input 8', () {
      expect(part2('day_2/inputs/input_8.txt'), 103);
    });

    test('puzzle', () {
      expect(part2('day_2/puzzle/input.txt'), 6415);
    });
  });
}
