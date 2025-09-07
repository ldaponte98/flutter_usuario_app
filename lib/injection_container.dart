// lib/injection_container.dart - AGREGAR NUEVAS DEPENDENCIAS
import 'package:get_it/get_it.dart';
import 'data/datasources/impl/user_local_datasource_impl.dart';
import 'data/datasources/user_local_datasource.dart';
import 'data/repositories/user_repository_impl.dart';
import 'domain/repositories/user_repository.dart';
import 'domain/usecases/create_user_usecase.dart';
import 'domain/usecases/get_user_usecase.dart';
import 'domain/usecases/get_all_users_usecase.dart'; // ← NUEVO
import 'domain/usecases/add_address_usecase.dart';
import 'domain/usecases/remove_address_usecase.dart';
import 'presentation/bloc/user_bloc.dart';
import 'presentation/bloc/user_list_bloc.dart'; // ← NUEVO
import 'presentation/bloc/address_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // BLoCs
  sl.registerFactory(() => UserBloc(createUserUseCase: sl()));
  sl.registerFactory(() => UserListBloc(getAllUsersUseCase: sl())); // ← NUEVO
  sl.registerFactory(() => AddressBloc(
    addAddressUseCase: sl(),
    removeAddressUseCase: sl(),
  ));

  // Use Cases
  sl.registerLazySingleton(() => CreateUserUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetUserUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetAllUsersUseCase(repository: sl())); // ← NUEVO
  sl.registerLazySingleton(() => AddAddressUseCase(repository: sl()));
  sl.registerLazySingleton(() => RemoveAddressUseCase(repository: sl()));

  // Repository
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(dataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(),
  );
}