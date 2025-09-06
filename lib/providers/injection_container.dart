import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/logic_helper/local_data_source.dart';
import '../core/network/network_client.dart';
import '../core/network/network_info.dart';
import 'features/sign_in.dart';

final sl = GetIt.instance;

Future<void> injectDependencies(String baseUrl) async {
  // Features
  injectSignIn(sl);
  // Core
  sl.registerLazySingleton<LocalDataSource>(
    () => LocalDataSourceImpl(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<NetworkClient>(
    () => NetworkClient(
      dio: sl<Dio>(),
      baseUrl: baseUrl,
      localDataSource: sl<LocalDataSource>(),
    ),
  );

  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl<Connectivity>()),
  );

  // External
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<Connectivity>(() => Connectivity());

  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);
}
