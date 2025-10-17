import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/adventure.dart';
import '../repositories/adventure_repository.dart';

class SearchAdventures {
  final AdventureRepository repository;

  SearchAdventures(this.repository);

  Future<Either<Failure, List<Adventure>>> call(String keyword) {
    return repository.searchAdventures(keyword);
  }
}
