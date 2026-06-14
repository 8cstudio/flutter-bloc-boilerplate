import 'package:my_bloc_app/data/data_sources/remote/apis/auth/auth_api.dart';
import 'package:my_bloc_app/domain/entities/user/user_entity.dart';
import 'package:my_bloc_app/domain/params/auth/sign_in_params.dart';
import 'package:my_bloc_app/domain/params/auth/sign_up_params.dart';

/// Local auth stub used when [FlavorConfig.useMockAuth] is enabled.
/// No network calls — accepts any credentials that pass form validation.
class AuthApiMockImpl implements AuthApi {
  @override
  Future<UserEntity> signIn(SignInParams params) async {
    return _mockUser(
      email: params.email,
      name: params.email.split('@').first,
    );
  }

  @override
  Future<UserEntity> signUp(SignUpParams params) async {
    return _mockUser(
      email: params.email,
      name: params.name,
    );
  }

  @override
  Future<void> signOut() async {}

  @override
  Future<UserEntity> getCurrentUser() async {
    throw UnsupportedError(
      'Mock auth reads the current user from local storage via AuthRepository.',
    );
  }

  UserEntity _mockUser({
    required String email,
    required String name,
  }) {
    return UserEntity(
      id: 'mock-${email.hashCode.abs()}',
      name: name,
      email: email,
      accessToken: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }
}
