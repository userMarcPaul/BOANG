import 'package:dartz/dartz.dart';
import '../../../../../../core/failure.dart';
import '../entities/user_account.dart';
import '../repositories/user_repository.dart';

class SignUpUser {
  final UserRepository repository;

  SignUpUser(this.repository);

  Future<Either<Failure, UserAccount>> call({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
  }) async {
    return await repository.signUp(
      email: email,
      password: password,
      displayName: displayName,
      role: role,
    );
  }
}
