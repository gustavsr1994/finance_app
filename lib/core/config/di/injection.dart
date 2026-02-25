import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../../app/presentation/controller/home_controller.dart';

final getIt = GetIt.instance;

Future init() async {
  getIt.registerFactory(() => Dio());
  // getIt.registerLazySingleton(() => PokeDataSourceImpl(dio: getIt()));
  // getIt.registerLazySingleton(() => PokeRepositoryImpl(dataSource: getIt()));
  // getIt.registerLazySingleton(() => GetPokeUsecase(getIt()));
  // getIt.registerLazySingleton(() => GetDetailUsecase(getIt()));
  // getIt.registerLazySingleton(() => GetSpecialUsecase(getIt()));
  // getIt.registerLazySingleton(() => GetEvolutionUsecase(getIt()));

  // getIt.registerFactory(() => DetailController(getIt(), getIt()));
  getIt.registerFactory(() => HomeController());
}
