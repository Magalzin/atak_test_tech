part of 'scrapping_cubit.dart';

abstract class ScrappingState extends Equatable {
  const ScrappingState();

  @override
  List<Object> get props => [];
}

class ScrappingInitial extends ScrappingState {}
class ScrappingLoading extends ScrappingState {}
class ScrappingLoaded extends ScrappingState {
  final List<ScrappingResponseModel> data;

  ScrappingLoaded({required this.data});

  @override
  List<Object> get props => [data];
}
class ScrappingError extends ScrappingState {
  final String message;

  ScrappingError({required this.message});

  @override
  List<Object> get props => [message];
}