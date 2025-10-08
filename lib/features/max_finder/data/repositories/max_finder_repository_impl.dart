
import 'dart:math';

import 'package:max_finder_app/features/max_finder/domain/entities/max_finder_input.dart';
import 'package:max_finder_app/features/max_finder/domain/entities/max_finder_result.dart';
import 'package:max_finder_app/features/max_finder/domain/repositories/max_finder_repository.dart';

class MaxFinderRepositoryImpl implements MaxFinderRepository {
  @override
  Future<MaxFinderResult> findMaxNumber(MaxFinderInput input) async {
    // En una app real, esto podría venir de una API o base de datos.
    // Aquí, la lógica es simple y se ejecuta localmente.
    final double maxNum = max(input.numberA, max(input.numberB, input.numberC));
    
    // Simulamos un pequeño retraso, como si fuera una llamada a una API.
    await Future.delayed(const Duration(milliseconds: 300));

    return MaxFinderResult(maxNumber: maxNum);
  }
}
