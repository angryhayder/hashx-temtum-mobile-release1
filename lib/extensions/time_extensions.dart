extension PrepTimeParser on String {
  /// Converts "HH:MM" format into total minutes, like "01:10" ➝ "70min"
  String toTotalMinutes() {
    final parts = split(':');
    if (parts.length != 2) return this;

    final hours = int.tryParse(parts[0]) ?? 0;
    final minutes = int.tryParse(parts[1]) ?? 0;

    final total = (hours * 60) + minutes;
    return '$total min';
  }
}