import 'package:dartz/dartz.dart';
import '../../../../../../core/failure.dart';
import '../entities/user_account.dart';
import '../repositories/user_repository.dart';

class SignInUser { // Use Case
  final UserRepository repository;
  SignInUser(this.repository);

  Future<Either<Failure, UserAccount>> call({
    required String email,
    required String password,
  }) async {
    return await repository.signIn(
      email: email,
      password: password,
    );
  }
}
