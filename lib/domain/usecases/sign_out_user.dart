import 'package:dartz/dartz.dart';
import '../../../../../../core/failure.dart';
import '../repositories/user_repository.dart';

class SignOutUser {
  final UserRepository repository;

  SignOutUser(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.signOut();
  }
}
