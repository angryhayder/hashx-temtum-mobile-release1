extension NumExtensions on num {
  String get removeDecimalZeroFormat => toStringAsFixed(truncateToDouble() == this ? 0 : 2);
}
