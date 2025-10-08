class Metric {
  static void log(String key, int ms, [Map<String, Object?> extra = const {}]) {
    // Einheitliches Log-Format für späteres Parsen
    final parts = ['[METRIC]', '$key=${ms}ms'];
    extra.forEach((k, v) => parts.add('$k=$v'));
    // ignore: avoid_print
    print(parts.join(' '));
  }
}
