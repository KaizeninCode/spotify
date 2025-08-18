import 'package:dartz/dartz.dart';
import 'package:spotify/core/usecases/usecase.dart';
import 'package:spotify/data/models/auth/login_user_request.dart';
import 'package:spotify/domain/repository/auth/auth.dart';
import 'package:spotify/service_locator.dart';

class LoginUseCase implements UseCase<Either, LoginUserRequest> {
  @override
  Future<Either> call(LoginUserRequest params) async {
    return await sl<AuthRepository>().login(params);
  }
}
