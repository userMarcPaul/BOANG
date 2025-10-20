// lib/features/guide/domain/usecases/update_verification_status.dart
import 'package:dartz/dartz.dart';
import '../repositories/guide_repository.dart';
import '../failures/failure.dart';

class UpdateVerificationStatus {
  final GuideRepository repository;
  UpdateVerificationStatus(this.repository);

  Future<Either<Failure, void>> call({
    required String guideId,
    required String status, // 'approved' | 'rejected' | 'pending'
  }) async {
    return await repository.updateVerificationStatus(
      guideId: guideId,
      status: status,
    );
  }
}
