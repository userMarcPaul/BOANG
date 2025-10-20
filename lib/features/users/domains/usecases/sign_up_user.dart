// lib/features/user/domain/usecases/sign_up_user.dart
import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';
import '../failures/failure.dart';

class SignUpUser {
  final UserRepository repository;
  SignUpUser(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    return await repository.signUp(
      name: name,
      email: email,
      password: password,
      role: role,
    );
  }
}
