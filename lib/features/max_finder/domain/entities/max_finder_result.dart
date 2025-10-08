
import 'package:equatable/equatable.dart';

class MaxFinderResult extends Equatable {
  final double maxNumber;

  const MaxFinderResult({required this.maxNumber});

  @override
  List<Object?> get props => [maxNumber];
}
