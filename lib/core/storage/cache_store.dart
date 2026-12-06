import 'dart:convert';

import 'key_value_store.dart';

class CachedEntry {
  const CachedEntry(this.json, this.updatedAt);
  final Object? json;
  final DateTime updatedAt;
}

/// JSON snapshot cache for offline reading. Each entry stores when it was
/// last refreshed from the server.
class CacheStore {
  CacheStore(this._kv);

  final KeyValueStore _kv;
  static const _prefix = 'cache:';

  Future<void> write(String key, Object? json, {DateTime? at}) => _kv.put(
    '$_prefix$key',
    jsonEncode({
      'at': (at ?? DateTime.now()).toUtc().toIso8601String(),
      'v': json,
    }),
  );

  CachedEntry? read(String key) {
    final raw = _kv.get('$_prefix$key');
    if (raw == null) return null;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return CachedEntry(m['v'], DateTime.parse(m['at'] as String).toLocal());
    } catch (_) {
      return null;
    }
  }

  /// Most recent update across all cached entries.
  DateTime? get lastUpdated {
    DateTime? latest;
    for (final k in _kv.keys.where((k) => k.startsWith(_prefix))) {
      final e = read(k.substring(_prefix.length));
      if (e != null && (latest == null || e.updatedAt.isAfter(latest))) {
        latest = e.updatedAt;
      }
    }
    return latest;
  }

  Future<void> clear() async {
    for (final k in _kv.keys.where((k) => k.startsWith(_prefix)).toList()) {
      await _kv.remove(k);
    }
  }
}
