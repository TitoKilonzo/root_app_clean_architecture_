import 'package:hive/hive.dart';
import '../../../core/errors/exceptions.dart';
import '../../models/user_model.dart';

abstract interface class UserLocalDataSource {
  Future<UserModel?> getCachedUser(String id);
  Future<void> cacheUser(UserModel user);
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  static const _boxName = 'users';

  @override
  Future<UserModel?> getCachedUser(String id) async {
    try {
      final box = await Hive.openBox<Map>(_boxName);
      final data = box.get(id);
      return data == null ? null : UserModel.fromJson(Map<String, dynamic>.from(data));
    } catch (e) {
      throw CacheException('Failed to load cached user: \$e');
    }
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    final box = await Hive.openBox<Map>(_boxName);
    await box.put(user.id, user.toJson());
  }
}
