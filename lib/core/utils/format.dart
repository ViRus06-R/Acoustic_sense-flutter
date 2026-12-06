import 'package:intl/intl.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Formatting helpers. All wall-clock times are shown in the organisation
/// timezone (default Asia/Karachi).
abstract final class Fmt {
  static bool _tzReady = false;
  static tz.Location? _location;
  static String _zoneName = 'Asia/Karachi';

  static void setTimezone(String name) {
    _ensureTz();
    try {
      _location = tz.getLocation(name);
      _zoneName = name;
    } catch (_) {
      _location = tz.getLocation('Asia/Karachi');
      _zoneName = 'Asia/Karachi';
    }
  }

  static String get timezoneName => _zoneName;

  static void _ensureTz() {
    if (_tzReady) return;
    tzdata.initializeTimeZones();
    _tzReady = true;
  }

  static DateTime local(DateTime t) {
    _ensureTz();
    _location ??= tz.getLocation(_zoneName);
    return tz.TZDateTime.from(t, _location!);
  }

  /// Scores always use 3 decimals, e.g. 0.071.
  static String score(double v) => v.toStringAsFixed(3);

  static String thr(double v) => 'thr ${score(v)}';

  static String percent(double v, {int digits = 0}) =>
      '${v >= 0 ? '+' : ''}${v.toStringAsFixed(digits)}%';

  static String time(DateTime t) => DateFormat('HH:mm').format(local(t));
  static String timeSec(DateTime t) => DateFormat('HH:mm:ss').format(local(t));
  static String date(DateTime t) => DateFormat('d MMM yyyy').format(local(t));
  static String shortDate(DateTime t) => DateFormat('d MMM').format(local(t));
  static String dateTime(DateTime t) =>
      DateFormat('d MMM, HH:mm').format(local(t));
  static String dayHeader(DateTime t, {DateTime? now}) {
    final n = local(now ?? DateTime.now());
    final d = local(t);
    final today = DateTime(n.year, n.month, n.day);
    final day = DateTime(d.year, d.month, d.day);
    final diff = today.difference(day).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return DateFormat('EEEE, d MMM').format(d);
  }

  static String relative(DateTime t, {DateTime? now}) {
    final d = (now ?? DateTime.now()).difference(t);
    if (d.isNegative || d.inSeconds < 45) return 'just now';
    if (d.inMinutes < 60) return '${d.inMinutes} min ago';
    if (d.inHours < 24) return '${d.inHours} h ago';
    if (d.inDays < 30) return '${d.inDays} d ago';
    return date(t);
  }

  static String duration(int seconds) {
    if (seconds < 60) return '${seconds}s';
    final m = seconds ~/ 60;
    if (m < 60) return '$m min';
    final h = m ~/ 60;
    final rm = m % 60;
    if (h < 24) return rm == 0 ? '$h h' : '$h h $rm min';
    final days = h ~/ 24;
    return '$days d ${h % 24} h';
  }

  static String uptime(int seconds) {
    final d = seconds ~/ 86400;
    final h = (seconds % 86400) ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    if (d > 0) return '${d}d ${h}h';
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  static String mmss(Duration d) {
    final s = d.inSeconds < 0 ? 0 : d.inSeconds;
    final mm = (s ~/ 60).toString().padLeft(2, '0');
    final ss = (s % 60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  static String count(int n) => NumberFormat.decimalPattern().format(n);
}
