// lib/features/user/domain/usecases/sign_in_user.dart
import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';
import '../failures/failure.dart';

class SignInUser {
  final UserRepository repository;
  SignInUser(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) async {
    return await repository.signIn(email: email, password: password);
  }
}
