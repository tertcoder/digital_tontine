import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../network/http_client.dart';

import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

import '../../features/groups/data/datasources/groups_local_datasource.dart';
import '../../features/groups/data/datasources/groups_remote_datasource.dart';
import '../../features/groups/data/repositories/groups_repository_impl.dart';
import '../../features/groups/domain/repositories/groups_repository.dart';
import '../../features/groups/domain/usecases/get_groups_usecase.dart';
import '../../features/groups/domain/usecases/create_group_usecase.dart';
import '../../features/groups/presentation/bloc/groups_bloc.dart';

import '../../features/savings/data/datasources/savings_local_datasource.dart';
import '../../features/savings/data/datasources/savings_remote_datasource.dart';
import '../../features/savings/data/repositories/savings_repository_impl.dart';
import '../../features/savings/domain/repositories/savings_repository.dart';
import '../../features/savings/domain/usecases/get_contributions_usecase.dart';
import '../../features/savings/domain/usecases/get_savings_summary_usecase.dart';
import '../../features/savings/domain/usecases/make_contribution_usecase.dart';
import '../../features/savings/presentation/bloc/savings_bloc.dart';

import '../../features/loans/data/datasources/loans_local_datasource.dart';
import '../../features/loans/data/datasources/loans_remote_datasource.dart';
import '../../features/loans/data/repositories/loans_repository_impl.dart';
import '../../features/loans/domain/repositories/loans_repository.dart';
import '../../features/loans/domain/usecases/get_loans_usecase.dart';
import '../../features/loans/domain/usecases/request_loan_usecase.dart';
import '../../features/loans/presentation/bloc/loans_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core dependencies
  await _initCore();
  
  // Features - Authentication
  _initAuth();
  
  // Features - Groups
  _initGroups();
  
  // Features - Savings
  _initSavings();
  
  // Features - Loans
  _initLoans();
}

Future<void> _initCore() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  
  sl.registerLazySingleton(() => http.Client());
  
  // HTTP Client
  sl.registerLazySingleton(() => HttpClient(sl(), sl()));
}

void _initAuth() {
  // Bloc
  sl.registerFactory(() => AuthBloc(
        loginUsecase: sl(),
        logoutUsecase: sl(),
        registerUsecase: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => LoginUsecase(sl()));
  sl.registerLazySingleton(() => LogoutUsecase(sl()));
  sl.registerLazySingleton(() => RegisterUsecase(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(httpClient: sl()),
  );
  
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );
}

void _initGroups() {
  // Bloc
  sl.registerFactory(() => GroupsBloc(
        getGroupsUsecase: sl(),
        createGroupUsecase: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => GetGroupsUsecase(sl()));
  sl.registerLazySingleton(() => CreateGroupUsecase(sl()));

  // Repository
  sl.registerLazySingleton<GroupsRepository>(
    () => GroupsRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<GroupsRemoteDataSource>(
    () => GroupsRemoteDataSourceImpl(httpClient: sl()),
  );
  
  sl.registerLazySingleton<GroupsLocalDataSource>(
    () => GroupsLocalDataSourceImpl(),
  );
}

void _initSavings() {
  // Bloc
  sl.registerFactory(() => SavingsBloc(
        getContributionsUsecase: sl(),
        getSavingsSummaryUsecase: sl(),
        makeContributionUsecase: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => GetContributionsUsecase(sl()));
  sl.registerLazySingleton(() => GetSavingsSummaryUsecase(sl()));
  sl.registerLazySingleton(() => MakeContributionUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SavingsRepository>(
    () => SavingsRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<SavingsRemoteDataSource>(
    () => SavingsRemoteDataSourceImpl(httpClient: sl()),
  );
  
  sl.registerLazySingleton<SavingsLocalDataSource>(
    () => SavingsLocalDataSourceImpl(),
  );
}

void _initLoans() {
  // Bloc
  sl.registerFactory(() => LoansBloc(
        getLoansUsecase: sl(),
        requestLoanUsecase: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => GetLoansUsecase(sl()));
  sl.registerLazySingleton(() => RequestLoanUsecase(sl()));

  // Repository
  sl.registerLazySingleton<LoansRepository>(
    () => LoansRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<LoansRemoteDataSource>(
    () => LoansRemoteDataSourceImpl(httpClient: sl()),
  );
  
  sl.registerLazySingleton<LoansLocalDataSource>(
    () => LoansLocalDataSourceImpl(),
  );
}
