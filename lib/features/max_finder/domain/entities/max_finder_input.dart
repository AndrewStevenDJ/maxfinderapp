
import 'package:equatable/equatable.dart';

class MaxFinderInput extends Equatable {
  final double numberA;
  final double numberB;
  final double numberC;

  const MaxFinderInput({
    required this.numberA,
    required this.numberB,
    required this.numberC,
  });

  @override
  List<Object?> get props => [numberA, numberB, numberC];
}
