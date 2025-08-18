import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/auth/create_user_request.dart';
import 'package:spotify/data/models/auth/login_user_request.dart';

abstract class AuthRepository {
  Future<Either> register(CreateUserRequest request);
  Future<Either> login(LoginUserRequest request);
}
