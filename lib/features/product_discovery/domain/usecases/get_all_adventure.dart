import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/adventure.dart';
import '../repositories/adventure_repository.dart';

class GetAllAdventures {
  final AdventureRepository repository;

  GetAllAdventures(this.repository);

  Future<Either<Failure, List<Adventure>>> call() {
    return repository.getAllAdventures();
  }
}
