
import 'package:max_finder_app/features/max_finder/domain/entities/max_finder_input.dart';
import 'package:max_finder_app/features/max_finder/domain/entities/max_finder_result.dart';
import 'package:max_finder_app/features/max_finder/domain/repositories/max_finder_repository.dart';

class FindMaxNumber {
  final MaxFinderRepository repository;

  FindMaxNumber(this.repository);

  Future<MaxFinderResult> call(MaxFinderInput input) async {
    return await repository.findMaxNumber(input);
  }
}
