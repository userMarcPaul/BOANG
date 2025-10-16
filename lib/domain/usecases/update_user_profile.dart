import 'package:dartz/dartz.dart';
import '../../core/failure.dart';
import '../entities/user_account.dart';
import '../repositories/user_repository.dart';

class UpdateUserProfile {
  final UserRepository repository;

  UpdateUserProfile(this.repository);

  Future<Either<Failure, UserAccount>> call({
    required String id,
    String? displayName,
    String? photoUrl,
    UserRole? role,
  }) async {
    return await repository.updateProfile(
      id: id,
      displayName: displayName,
      photoUrl: photoUrl,
      role: role,
    );
  }
}
