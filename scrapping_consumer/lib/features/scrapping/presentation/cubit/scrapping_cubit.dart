import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:scrapping_consumer/features/scrapping/domain/models/response_model.dart';
import 'package:scrapping_consumer/features/scrapping/domain/usecases/scrapping_usecases.dart';

part 'scrapping_state.dart';

class ScrappingCubit extends Cubit<ScrappingState> {
  final IScrappingUseCases useCases;

  ScrappingCubit({required this.useCases}) : super(ScrappingInitial());

  Future<void> fetchScrappingData(String query) async {
    emit(ScrappingLoading());
    try {
      final data = await useCases.getScrappingData(query);
      emit(ScrappingLoaded(data: data));
    } catch (e) {
      emit(ScrappingError(message: e.toString()));
    }
  }
}
