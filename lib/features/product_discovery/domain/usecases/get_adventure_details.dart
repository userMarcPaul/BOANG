import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/adventure.dart';
import '../repositories/adventure_repository.dart';

class GetAdventureDetails {
  final AdventureRepository repository;

  GetAdventureDetails(this.repository);

  Future<Either<Failure, Adventure>> call(String adventureId) {
    return repository.getAdventureDetails(adventureId);
  }
}
