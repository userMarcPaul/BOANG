// lib/features/guide/domain/usecases/create_guide_profile.dart
import 'package:dartz/dartz.dart';
import '../entities/guide_entity.dart';
import '../repositories/guide_repository.dart';
import '../failures/failure.dart';

class CreateGuideProfile {
  final GuideRepository repository;
  CreateGuideProfile(this.repository);

  Future<Either<Failure, void>> call(GuideEntity guide) async {
    return await repository.createGuideProfile(guide);
  }
}
