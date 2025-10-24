import 'package:get_storage/get_storage.dart';

class CacheHelper {
  static late GetStorage _box;

  /// Initialize GetStorage
  static Future<void> init() async {
    await GetStorage.init();
    _box = GetStorage();
  }

  /// Save data (auto handles type)
  Future<void> saveData({required String key, required dynamic value}) async {
    await _box.write(key, value);
  }

  /// Get data (can return any type)
  dynamic getData({required String key}) {
    return _box.read(key);
  }

  /// Get data as String
  String? getDataString({required String key}) {
    final data = _box.read(key);
    return data is String ? data : data?.toString();
  }

  /// Remove a specific key
  Future<void> removeData({required String key}) async {
    await _box.remove(key);
  }

  /// Check if key exists
  bool containsKey({required String key}) {
    return _box.hasData(key);
  }

  /// Clear all data
  Future<void> clearData() async {
    await _box.erase();
  }

  /// Put (alias for saveData)
  Future<void> put({required String key, required dynamic value}) async {
    await _box.write(key, value);
  }
}
