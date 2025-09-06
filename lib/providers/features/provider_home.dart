import 'package:get_it/get_it.dart';

import '../../core/network/network_client.dart';
import '../../core/network/network_info.dart';
import '../../features/authentication/sign_in/data/repository/sign_in_repository.dart';
import '../../features/authentication/sign_in/domain/sign_in_cubit/sign_in_cubit.dart';

void injectProviderDashboard(GetIt sl) {
  ///State Management:
  sl.registerLazySingleton<SignInCubit>(
    () => SignInCubit(repository: sl<SignInRepository>()),
  );

  ///Repositories:
  sl.registerFactory<SignInRepository>(
    () => SignInRepository(networkInfo: sl<NetworkInfo>(), networkClient: sl<NetworkClient>()),
  );
}
