import 'package:scrapping_consumer/features/scrapping/data/repositories/scrapping_repository.dart';
import 'package:scrapping_consumer/features/scrapping/domain/models/response_model.dart';

abstract interface class IScrappingUseCases {
  Future<List<ScrappingResponseModel>> getScrappingData(String query);
}

class ScrappingUseCases implements IScrappingUseCases {
  final IScrappingRepository repository;

  ScrappingUseCases({required this.repository});

  @override
  Future<List<ScrappingResponseModel>> getScrappingData(String query) async {
    return repository.getJsonScrappingData(query);
  }
}