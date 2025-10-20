// lib/features/user/domain/repositories/user_repository.dart
import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';
import '../failures/failure.dart';

abstract class UserRepository {
  /// Sign up new user using Firebase Authentication
  Future<Either<Failure, UserEntity>> signUp({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  });

  /// Sign in existing user
  Future<Either<Failure, UserEntity>> signIn({
    required String email,
    required String password,
  });

  /// Get user profile from Firestore
  Future<Either<Failure, UserEntity>> getUserProfile(String uid);

  /// Update user profile information
  Future<Either<Failure, void>> updateUserProfile(UserEntity user);

  /// Sign out current user
  Future<Either<Failure, void>> signOut();
}
