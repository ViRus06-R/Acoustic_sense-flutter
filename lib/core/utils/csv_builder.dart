import 'package:csv/csv.dart';

/// Builds RFC 4180 CSV text. Fields containing commas, quotes or line breaks
/// are quoted and embedded quotes doubled. Text cells that a spreadsheet would
/// treat as a formula (=, +, @, tab, CR, or "-" not followed by a digit) are
/// prefixed with an apostrophe to prevent CSV injection.
abstract final class CsvBuilder {
  static final _csv = Csv(lineDelimiter: '\r\n');

  static String build(List<String> headers, List<List<Object?>> rows) {
    final data = <List<Object?>>[
      headers.map(_sanitize).toList(),
      for (final r in rows) r.map(_sanitize).toList(),
    ];
    return _csv.encode(data);
  }

  static Object? _sanitize(Object? v) {
    if (v == null) return '';
    if (v is num || v is bool) return v;
    final s = v.toString();
    if (s.isEmpty) return s;
    final c = s[0];
    final risky =
        c == '=' ||
        c == '+' ||
        c == '@' ||
        c == '\t' ||
        c == '\r' ||
        (c == '-' && (s.length == 1 || !RegExp(r'[0-9.]').hasMatch(s[1])));
    return risky ? "'$s" : s;
  }
}
