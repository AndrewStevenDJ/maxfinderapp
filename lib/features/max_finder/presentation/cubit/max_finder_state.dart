
part of 'max_finder_cubit.dart';

abstract class MaxFinderState extends Equatable {
  const MaxFinderState();

  @override
  List<Object> get props => [];
}

class MaxFinderInitial extends MaxFinderState {}

class MaxFinderLoading extends MaxFinderState {}

class MaxFinderLoaded extends MaxFinderState {
  final double maxNumber;

  const MaxFinderLoaded(this.maxNumber);

  @override
  List<Object> get props => [maxNumber];
}

class MaxFinderError extends MaxFinderState {
  final String message;

  const MaxFinderError(this.message);

  @override
  List<Object> get props => [message];
}
