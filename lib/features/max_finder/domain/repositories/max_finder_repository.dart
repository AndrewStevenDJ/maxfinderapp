
import 'package:max_finder_app/features/max_finder/domain/entities/max_finder_input.dart';
import 'package:max_finder_app/features/max_finder/domain/entities/max_finder_result.dart';

abstract class MaxFinderRepository {
  Future<MaxFinderResult> findMaxNumber(MaxFinderInput input);
}
