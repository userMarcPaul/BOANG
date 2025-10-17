import 'package:dartz/dartz.dart';
import '../entities/adventure.dart';
import '../../../../core/error/failures.dart';

abstract class AdventureRepository {
  Future<Either<Failure, List<Adventure>>> getAllAdventures();
  Future<Either<Failure, List<Adventure>>> searchAdventures(String keyword);
  Future<Either<Failure, List<Adventure>>> filterAdventures({
    String? location,
    String? difficulty,
    double? minPrice,
    double? maxPrice,
    int? durationHours,
  });
  Future<Either<Failure, Adventure>> getAdventureDetails(String adventureId);
}
