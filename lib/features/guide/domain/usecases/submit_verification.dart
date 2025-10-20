// lib/features/guide/domain/usecases/submit_verification.dart
import 'package:dartz/dartz.dart';
import '../repositories/guide_repository.dart';
import '../failures/failure.dart';

class SubmitVerification {
  final GuideRepository repository;
  SubmitVerification(this.repository);

  Future<Either<Failure, void>> call({
    required String guideId,
    required String certifications,
    required String experience,
  }) async {
    return await repository.submitVerification(
      guideId: guideId,
      certifications: certifications,
      experience: experience,
    );
  }
}
