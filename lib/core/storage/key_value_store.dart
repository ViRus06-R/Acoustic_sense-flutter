import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:hive_ce/hive_ce.dart';
import 'package:path_provider/path_provider.dart';

/// Small string key-value store. Backed by Hive in the app and by memory in
/// tests. Never used for tokens (see [TokenStore]).
abstract class KeyValueStore {
  String? get(String key);
  Future<void> put(String key, String value);
  Future<void> remove(String key);
  Iterable<String> get keys;
  Future<void> clear();
}

class HiveKeyValueStore implements KeyValueStore {
  HiveKeyValueStore(this._box);

  final Box<String> _box;

  /// Initialises Hive in the app-support directory and opens [name].
  static Future<HiveKeyValueStore> open(String name) async {
    // On the web Hive uses IndexedDB and needs no directory.
    if (!kIsWeb) {
      final dir = await getApplicationSupportDirectory();
      Hive.init('${dir.path}/hive');
    }
    return HiveKeyValueStore(await Hive.openBox<String>(name));
  }

  @override
  String? get(String key) => _box.get(key);

  @override
  Future<void> put(String key, String value) => _box.put(key, value);

  @override
  Future<void> remove(String key) => _box.delete(key);

  @override
  Iterable<String> get keys => _box.keys.cast<String>();

  @override
  Future<void> clear() async {
    await _box.clear();
  }
}

class MemoryKeyValueStore implements KeyValueStore {
  final Map<String, String> data = {};

  @override
  String? get(String key) => data[key];

  @override
  Future<void> put(String key, String value) async => data[key] = value;

  @override
  Future<void> remove(String key) async => data.remove(key);

  @override
  Iterable<String> get keys => data.keys;

  @override
  Future<void> clear() async => data.clear();
}
