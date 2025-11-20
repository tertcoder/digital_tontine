import '../../../../core/config/api_config.dart';
import '../../../../core/network/http_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String name, String email, String phone, String password);
  Future<UserModel> getProfile();
  Future<UserModel> updateProfile(String name, String phone, String? avatar);
  Future<void> changePassword(String currentPassword, String newPassword);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final HttpClient httpClient;

  AuthRemoteDataSourceImpl({required this.httpClient});

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await httpClient.post(
        ApiConfig.login,
        {
          'email': email,
          'password': password,
        },
        requiresAuth: false,
      );

      if (response['success'] == true && response['data'] != null) {
        final userData = response['data'];
        final token = userData['token'];
        final user = UserModel.fromJson(userData['user']);

        // Save the token
        await httpClient.saveAuthToken(token);

        return user;
      } else {
        throw ServerException(response['message'] ?? 'Login failed');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> register(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    try {
      final response = await httpClient.post(
        ApiConfig.register,
        {
          'name': name,
          'email': email,
          'phone': phone,
          'password': password,
        },
        requiresAuth: false,
      );

      if (response['success'] == true && response['data'] != null) {
        final userData = response['data'];
        final token = userData['token'];
        final user = UserModel.fromJson(userData['user']);

        // Save the token
        await httpClient.saveAuthToken(token);

        return user;
      } else {
        throw ServerException(response['message'] ?? 'Registration failed');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Registration failed: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> getProfile() async {
    try {
      final response = await httpClient.get(ApiConfig.profile);

      if (response['success'] == true && response['data'] != null) {
        return UserModel.fromJson(response['data']['user']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to get profile');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get profile: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> updateProfile(
    String name,
    String phone,
    String? avatar,
  ) async {
    try {
      final body = <String, dynamic>{
        'name': name,
        'phone': phone,
      };

      if (avatar != null) {
        body['avatar'] = avatar;
      }

      final response = await httpClient.put(ApiConfig.profile, body);

      if (response['success'] == true && response['data'] != null) {
        return UserModel.fromJson(response['data']['user']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to update profile');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to update profile: ${e.toString()}');
    }
  }

  @override
  Future<void> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    try {
      final response = await httpClient.put(
        ApiConfig.changePassword,
        {
          'currentPassword': currentPassword,
          'newPassword': newPassword,
        },
      );

      if (response['success'] != true) {
        throw ServerException(response['message'] ?? 'Failed to change password');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to change password: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    try {
      // Clear the stored token
      await httpClient.clearAuthToken();
    } catch (e) {
      throw ServerException('Logout failed: ${e.toString()}');
    }
  }
}
