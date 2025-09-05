import 'package:scrapping_consumer/features/scrapping/data/datasources/scrapping_datasource.dart';
import 'package:scrapping_consumer/features/scrapping/domain/models/response_model.dart';

abstract interface class IScrappingRepository {
  Future<List<ScrappingResponseModel>> getJsonScrappingData(String query);
}

class ScrappingRepository implements IScrappingRepository {
  final IScrappingDataSource datasource;

  ScrappingRepository({required this.datasource});

  @override
  Future<List<ScrappingResponseModel>> getJsonScrappingData(String query) async {
    final jsonData = await datasource.getJsonFromBackend(query);
    return jsonData.map((item) => ScrappingResponseModel.fromJson(item)).toList();
  }
}