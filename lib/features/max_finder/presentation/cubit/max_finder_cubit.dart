
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:max_finder_app/features/max_finder/domain/entities/max_finder_input.dart';
import 'package:max_finder_app/features/max_finder/domain/usecases/find_max_number.dart';

part 'max_finder_state.dart';

class MaxFinderCubit extends Cubit<MaxFinderState> {
  final FindMaxNumber findMaxNumberUseCase;

  MaxFinderCubit({required this.findMaxNumberUseCase}) : super(MaxFinderInitial());

  Future<void> findMax(String textA, String textB, String textC) async {
    emit(MaxFinderLoading());

    try {
      // 1. Parsear y validar la entrada
      final double numA = double.tryParse(textA) ?? 0.0;
      final double numB = double.tryParse(textB) ?? 0.0;
      final double numC = double.tryParse(textC) ?? 0.0;

      final input = MaxFinderInput(numberA: numA, numberB: numB, numberC: numC);

      // 2. Delegar la lógica de negocio al UseCase del dominio
      final result = await findMaxNumberUseCase(input);

      // 3. Emitir el estado con el resultado
      emit(MaxFinderLoaded(result.maxNumber));
      
    } catch (e) {
      emit(const MaxFinderError('Error al procesar los números.'));
    }
  }
}
