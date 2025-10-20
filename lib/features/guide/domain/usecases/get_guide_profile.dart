// lib/features/guide/domain/usecases/get_guide_profile.dart
import 'package:dartz/dartz.dart';
import '../entities/guide_entity.dart';
import '../repositories/guide_repository.dart';
import '../failures/failure.dart';

class GetGuideProfile {
  final GuideRepository repository;
  GetGuideProfile(this.repository);

  Future<Either<Failure, GuideEntity>> call(String guideId) async {
    return await repository.getGuideProfile(guideId);
  }
}
