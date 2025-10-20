// lib/features/user/domain/usecases/get_user_profile.dart
import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';
import '../failures/failure.dart';

class GetUserProfile {
  final UserRepository repository;
  GetUserProfile(this.repository);

  Future<Either<Failure, UserEntity>> call(String uid) async {
    return await repository.getUserProfile(uid);
  }
}
