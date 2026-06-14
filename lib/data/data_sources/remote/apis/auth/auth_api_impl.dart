import 'package:dio/dio.dart';
import 'package:my_bloc_app/core/dio/dio_client.dart';
import 'package:my_bloc_app/core/dio/exception/api_exception.dart';
import 'package:my_bloc_app/data/data_sources/remote/apis/auth/auth_api.dart';
import 'package:my_bloc_app/data/data_sources/remote/constants/network_constants.dart';
import 'package:my_bloc_app/domain/entities/user/user_entity.dart';
import 'package:my_bloc_app/domain/params/auth/sign_in_params.dart';
import 'package:my_bloc_app/domain/params/auth/sign_up_params.dart';

class AuthApiImpl implements AuthApi {
  final DioClient _dioClient;

  AuthApiImpl(this._dioClient);

  @override
  Future<UserEntity> signIn(SignInParams params) async {
    try {
      final response = await _dioClient.post(
        NetworkConstants.signIn,
        data: params.toJson(),
      );
      return UserEntity.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<UserEntity> signUp(SignUpParams params) async {
    try {
      final response = await _dioClient.post(
        NetworkConstants.signUp,
        data: params.toJson(),
      );
      return UserEntity.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _dioClient.post(NetworkConstants.signOut);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<UserEntity> getCurrentUser() async {
    try {
      final response = await _dioClient.get(NetworkConstants.currentUser);
      return UserEntity.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
