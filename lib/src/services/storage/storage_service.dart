import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  static late Box _box;

  static Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox('app_storage');
  }

  static Future<void> write(String key, dynamic value) => _box.put(key, value);
  static T? read<T>(String key) => _box.get(key) as T?;
  static Future<void> delete(String key) => _box.delete(key);
  static Future<void> clear() => _box.clear();
}
