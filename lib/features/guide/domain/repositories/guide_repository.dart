// lib/features/guide/domain/repositories/guide_repository.dart
import 'package:dartz/dartz.dart';
import '../entities/guide_entity.dart';
import '../failures/failure.dart';

abstract class GuideRepository {
  /// Create or update guide profile info (called after sign-up)
  Future<Either<Failure, void>> createGuideProfile(GuideEntity guide);

  /// Get guide profile by their Firebase UID
  Future<Either<Failure, GuideEntity>> getGuideProfile(String guideId);

  /// Submit verification documents or info for admin review
  Future<Either<Failure, void>> submitVerification({
    required String guideId,
    required String certifications,
    required String experience,
  });

  /// Update verification status (by Admin)
  Future<Either<Failure, void>> updateVerificationStatus({
    required String guideId,
    required String status, // 'approved' | 'rejected' | 'pending'
  });
}
