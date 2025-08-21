import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify/data/models/auth/create_user_request.dart';
import 'package:spotify/data/models/auth/login_user_request.dart';

abstract class AuthFirebaseService {
  Future<Either> register(CreateUserRequest request);

  Future<Either> login(LoginUserRequest request);
}

class AuthFirebaseServiceImpl extends AuthFirebaseService {
  @override
  Future<Either> login(LoginUserRequest request) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: request.email,
        password: request.password,
      );
      return Right('Logged in successfully.'); // successful request
    } on FirebaseAuthException catch (e) {
      // error handling logic
      String message = '';

      if (e.code == 'wrong-password') {
        message = 'The password provided is incorrect. Try again.';
      }  else if (e.code == 'user-not-found') {
        message = 'No user found for that email address. Are you sure you got it right?.';
      }  else if (e.code == 'invalid-email') {
        message = 'Invalid email address. Enter a valid email address.';
      } else {
        message = 'An unknown error occurred. Try again later.';
      }
      return Left(message); // return error message
    } catch (e) {
      // handle login error
      throw Exception('Login failed: $e');
    }
  }

  @override
  Future<Either> register(CreateUserRequest request) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: request.email,
        password: request.password,
      );
      return Right('Registration successful.'); // successful request
    } on FirebaseAuthException catch (e) {
      // error handling logic
      String message = '';

      if (e.code == 'weak-password') {
        message = 'The password provided is too weak. Try a stronger password.';
      } else if (e.code == 'email-already-in-use') {
        message = 'That email is already in use. Try a different email.';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email address. Enter a valid email.';
      } else {
        message = 'An unknown error occurred. Try again later.';
      }
      return Left(message); // return error message
    } catch (e) {
      // handle registration error
      throw Exception('Registration failed: $e');
    }
  }
}
