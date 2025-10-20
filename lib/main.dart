import 'features/feature1/domain/entities/guide_profile.dart';
import 'domain/usecases/sign_in_user.dart';
import 'features/feature1/domain/repositories/adventure_repository.dart';
import 'core/error/failures.dart';
import 'package:dartz/dartz.dart';

/// Temporary fake implementation (for testing only)
class FakeUserRepository implements UserRepository {
  @override
  Future<Either<Failure, UserAccount>> signIn({
    required String email,
    required String password,
  }) async {
    if (email == "test@boang.com" && password == "123456") {
      return Right(UserAccount(
        id: '001',
        email: email,
        displayName: 'Test User',
        role: UserRole.client,
        emailVerified: true,
      ));
    } else {
      return Left(AuthFailure("Invalid email or password"));
    }
  }

  // Stub out unused methods for now
  @override
  Future<Either<Failure, void>> deleteAccount() async => Right(null);

  @override
  Future<Either<Failure, UserAccount>> getCurrentUser() async =>
      Left(AuthFailure("Not implemented"));

  @override
  Future<Either<Failure, void>> sendEmailVerification() async =>
      Right(null);

  @override
  Future<Either<Failure, void>> signOut() async => Right(null);

  @override
  Future<Either<Failure, UserAccount>> signUp({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
  }) async =>
      Left(AuthFailure("Sign up not implemented"));

  @override
  Future<Either<Failure, UserAccount>> updateProfile({
    required String id,
    String? displayName,
    String? photoUrl,
    UserRole? role,
  }) async =>
      Left(AuthFailure("Update not implemented"));
}

void main() async {
  final repository = FakeUserRepository();
  final signInUser = SignInUser(repository);

  final result = await signInUser(
    email: "test@boang.com",
    password: "123456",
  );

  result.fold(
    (failure) => print("Error: ${failure.message}"),
    (user) => print("Welcome ${user.displayName}! Role: ${user.role}"),
  );
}
