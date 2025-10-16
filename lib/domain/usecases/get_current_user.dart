import 'package:dartz/dartz.dart';
import '../../core/failure.dart';
import '../entities/user_account.dart';
import '../repositories/user_repository.dart';

class GetCurrentUser {
  final UserRepository repository;

  GetCurrentUser(this.repository);

  Future<Either<Failure, UserAccount>> call() async {
    return await repository.getCurrentUser();
  }
}
