import 'package:advent_of_code_2026/day_3/day_3.dart';
import 'package:test/test.dart';

void main() {
  group('part 1', () {
    test('input 1', () {
      expect(part1('day_3/inputs/input_1.txt'), 1);
    });

    test('input 2', () {
      expect(part1('day_3/inputs/input_2.txt'), 1);
    });

    test('input 3', () {
      expect(part1('day_3/inputs/input_3.txt'), 1);
    });

    test('input 4', () {
      expect(part1('day_3/inputs/input_4.txt'), 1);
    });

    test('input 5', () {
      expect(part1('day_3/inputs/input_5.txt'), 2);
    });

    test('input 6', () {
      expect(part1('day_3/inputs/input_6.txt'), 2);
    });

    test('input 7', () {
      expect(part1('day_3/inputs/input_7.txt'), 2);
    });

    test('input 8', () {
      expect(part1('day_3/inputs/input_8.txt'), 2);
    });

    test('input 9', () {
      expect(part1('day_3/inputs/input_9.txt'), 5);
    });

    test('input 10', () {
      expect(part1('day_3/inputs/input_10.txt'), 30);
    });

    test('puzzle', () {
      expect(part1('day_3/puzzle/input.txt'), 377);
    });
  });

  group('part 2', () {
    test('input 12', () {
      expect(part2('day_3/inputs/input_12.txt'), 1);
    });

    test('input 13', () {
      expect(part2('day_3/inputs/input_13.txt'), 1);
    });

    test('input 14', () {
      expect(part2('day_3/inputs/input_14.txt'), 1);
    });

    test('input 15', () {
      expect(part2('day_3/inputs/input_15.txt'), 1);
    });

    test('input 16', () {
      expect(part2('day_3/inputs/input_16.txt'), 6);
    });

    test('input 17', () {
      expect(part2('day_3/inputs/input_17.txt'), 6);
    });

    test('input 18', () {
      expect(part2('day_3/inputs/input_18.txt'), 5);
    });

    test('input 19', () {
      expect(part2('day_3/inputs/input_19.txt'), 196);
    });

    test('puzzle', () {
      expect(part2('day_3/puzzle/input.txt'), 1773);
    });
  });
}
