import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:max_finder_app/core/themes/text_styles.dart';
import 'package:max_finder_app/features/max_finder/data/repositories/max_finder_repository_impl.dart';
import 'package:max_finder_app/features/max_finder/domain/usecases/find_max_number.dart';
import 'package:max_finder_app/features/max_finder/presentation/cubit/max_finder_cubit.dart';
import 'package:max_finder_app/features/max_finder/presentation/widgets/number_input_field.dart';

// En una app más grande, el Cubit se proveería desde más arriba en el árbol de widgets.
// Para este ejemplo, lo proveemos aquí mismo.
class MaxFinderPage extends StatelessWidget {
  const MaxFinderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MaxFinderCubit(
        // Aquí inyectamos las dependencias directamente.
        // En un proyecto real, esto se haría con un Service Locator como get_it.
        findMaxNumberUseCase: FindMaxNumber(MaxFinderRepositoryImpl()),
      ),
      child: const _MaxFinderView(),
    );
  }
}

class _MaxFinderView extends StatefulWidget {
  const _MaxFinderView();

  @override
  State<_MaxFinderView> createState() => _MaxFinderViewState();
}

class _MaxFinderViewState extends State<_MaxFinderView> {
  late final TextEditingController _controllerA;
  late final TextEditingController _controllerB;
  late final TextEditingController _controllerC;

  @override
  void initState() {
    super.initState();
    _controllerA = TextEditingController();
    _controllerB = TextEditingController();
    _controllerC = TextEditingController();
  }

  @override
  void dispose() {
    _controllerA.dispose();
    _controllerB.dispose();
    _controllerC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Max Finder'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              NumberInputField(controller: _controllerA, label: 'Número A'),
              NumberInputField(controller: _controllerB, label: 'Número B'),
              NumberInputField(controller: _controllerC, label: 'Número C'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  // Llama al método del Cubit para iniciar el cálculo
                  context.read<MaxFinderCubit>().findMax(
                        _controllerA.text,
                        _controllerB.text,
                        _controllerC.text,
                      );
                },
                child: const Text('Encontrar el Máximo'),
              ),
              const SizedBox(height: 32),
              // El BlocBuilder reconstruye solo esta parte de la UI
              BlocBuilder<MaxFinderCubit, MaxFinderState>(
                builder: (context, state) {
                  if (state is MaxFinderLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is MaxFinderLoaded) {
                    return Center(
                      child: Text(
                        state.maxNumber.toString(),
                        style: AppTextStyles.resultNumber,
                      ),
                    );
                  }
                  if (state is MaxFinderError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }
                  // Estado inicial
                  return const Center(
                    child: Text('Introduce los números para empezar.'),
                  );
                },
              ),
            ],
          ), 
        ),
      ),
    );
  }
}