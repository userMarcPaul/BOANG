import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/adventure.dart';
import '../repositories/adventure_repository.dart';

class FilterAdventures {
  final AdventureRepository repository;

  FilterAdventures(this.repository);

  Future<Either<Failure, List<Adventure>>> call({
    String? location,
    String? difficulty,
    double? minPrice,
    double? maxPrice,
    int? durationHours,
  }) {
    return repository.filterAdventures(
      location: location,
      difficulty: difficulty,
      minPrice: minPrice,
      maxPrice: maxPrice,
      durationHours: durationHours,
    );
  }
}
