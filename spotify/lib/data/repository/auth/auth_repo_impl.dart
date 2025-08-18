import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/auth/create_user_request.dart';
import 'package:spotify/data/models/auth/login_user_request.dart';
import 'package:spotify/data/sources/auth/auth_firebase_service.dart';
import 'package:spotify/domain/repository/auth/auth.dart';
import 'package:spotify/service_locator.dart';

class AuthenticationRepositoryImpl extends AuthRepository{
  @override
  Future<Either> login(LoginUserRequest request) async {
    return await sl<AuthFirebaseService>().login(request);
  }

  @override
  Future<Either> register(CreateUserRequest request) async {
    return await sl<AuthFirebaseService>().register(request);
  }

}