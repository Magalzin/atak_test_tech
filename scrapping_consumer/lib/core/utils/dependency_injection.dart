import 'package:get_it/get_it.dart';
import 'package:scrapping_consumer/features/scrapping/data/datasources/scrapping_datasource.dart';
import 'package:scrapping_consumer/features/scrapping/data/repositories/scrapping_repository.dart';
import 'package:scrapping_consumer/features/scrapping/domain/usecases/scrapping_usecases.dart';
import 'package:scrapping_consumer/features/scrapping/presentation/cubit/scrapping_cubit.dart';

final getItInstance = GetIt.instance;

void initScrappingInstance() {
  if (!getItInstance.isRegistered<IScrappingDataSource>()) {
    getItInstance.registerLazySingleton<IScrappingDataSource>(
      () => ScrappignDataSource(),
    );
  }

  if (!getItInstance.isRegistered<IScrappingRepository>()) {
    getItInstance.registerLazySingleton<IScrappingRepository>(
      () => ScrappingRepository(
        datasource: getItInstance<IScrappingDataSource>(),
      ),
    );
  }

  if (!getItInstance.isRegistered<IScrappingUseCases>()) {
    getItInstance.registerLazySingleton<IScrappingUseCases>(
      () => ScrappingUseCases(repository: getItInstance<IScrappingRepository>()),
    );
  }

  if (!getItInstance.isRegistered<ScrappingCubit>()) {
    getItInstance.registerFactory<ScrappingCubit>(
      () => ScrappingCubit(useCases: getItInstance<IScrappingUseCases>()),
    );
  }
}
