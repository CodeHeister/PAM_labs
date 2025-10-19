import 'dart:math';

class NumberFormatter {
  static final List<String Function(int)> _formats = [
    (n) => n.toString(),
    (n) => (n / 1000).toStringAsFixed(1) + 'k',
    (n) => (n / 1000000).toStringAsFixed(1) + 'M',
  ];

  static String format(int number) {
    int index = min(log(max(number, 1)) / log(1000), _formats.length - 1).floor();
    return _formats[index](number);
  }
}
