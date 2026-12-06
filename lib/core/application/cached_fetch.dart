import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/api_exception.dart';
import '../providers.dart';
import 'sync.dart';

/// Result that knows whether it came from the offline cache.
class Cached<T> {
  const Cached(this.data, this.updatedAt, {this.fromCache = false});
  final T data;
  final DateTime updatedAt;
  final bool fromCache;
}

/// Fetches from the repository and snapshots the result. On a network
/// failure it falls back to the last snapshot (read-only offline mode).
Future<Cached<T>> cachedFetch<T>(
  Ref ref, {
  required String key,
  required Future<T> Function() fetch,
  required Object? Function(T value) encode,
  required T Function(Object? json) decode,
}) async {
  final cache = ref.read(cacheStoreProvider);
  try {
    final value = await fetch();
    final now = DateTime.now();
    await cache.write(key, encode(value), at: now);
    ref.read(lastSyncProvider.notifier).mark(now);
    return Cached(value, now);
  } on ApiException catch (e) {
    if (!e.isNetwork) rethrow;
    final hit = cache.read(key);
    if (hit == null) rethrow;
    try {
      return Cached(decode(hit.json), hit.updatedAt, fromCache: true);
    } catch (_) {
      throw e;
    }
  }
}
