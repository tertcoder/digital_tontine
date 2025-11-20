import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<UserModel?> getCachedUser();
  Future<void> cacheUser(UserModel user);
  Future<void> clearUser();
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String name, String email, String phone, String password);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  UserModel? _cachedUser;

  @override
  Future<UserModel?> getCachedUser() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _cachedUser;
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _cachedUser = user;
  }

  @override
  Future<void> clearUser() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _cachedUser = null;
  }

  @override
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    
    // Mock validation
    if (email == 'jean@example.com' && password == 'password123') {
      final user = UserModel(
        id: 'user_001',
        name: 'Jean Mukasa',
        email: email,
        phone: '+257 79 123 456',
        avatar: null,
        createdAt: DateTime(2024, 1, 15),
      );
      await cacheUser(user);
      return user;
    } else {
      throw Exception('Invalid credentials');
    }
  }

  @override
  Future<UserModel> register(String name, String email, String phone, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    
    // Mock registration
    final user = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      phone: phone,
      avatar: null,
      createdAt: DateTime.now(),
    );
    
    await cacheUser(user);
    return user;
  }
}
