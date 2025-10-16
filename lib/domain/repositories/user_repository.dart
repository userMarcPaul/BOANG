import 'package:dartz/dartz.dart';
import '../../core/failure.dart';
import '../entities/user_account.dart';

/// Contract for all user-related operations.
/// The data layer will implement this using Firebase Authentication.
abstract class UserRepository {
  /// Register a new user.
  Future<Either<Failure, UserAccount>> signUp({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
  });

  /// Log in an existing user.
  Future<Either<Failure, UserAccount>> signIn({
    required String email,
    required String password,
  });

  /// Send an email verification link.
  Future<Either<Failure, void>> sendEmailVerification();

  /// Get the currently authenticated user.
  Future<Either<Failure, UserAccount>> getCurrentUser();

  /// Log out the current user.
  Future<Either<Failure, void>> signOut();

  /// Update user profile details.
  Future<Either<Failure, UserAccount>> updateProfile({
    required String id,
    String? displayName,
    String? photoUrl,
    UserRole? role,
  });

  /// Delete user account permanently.
  Future<Either<Failure, void>> deleteAccount();
}
