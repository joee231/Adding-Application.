// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../core/network/api_client.dart' as _i510;
import '../core/network/api_interceptor.dart' as _i290;
import '../core/network/error_interceptor.dart' as _i862;
import '../core/network/logging_interceptor.dart' as _i464;
import '../core/services/token_manager.dart' as _i497;
import '../core/websocket/socket_manager.dart' as _i652;
import '../core/websocket/socket_service.dart' as _i223;
import '../features/authentication/data/datasource/auth_remote_data_source.dart'
    as _i917;
import '../features/authentication/data/repositories/auth_repository_impl.dart'
    as _i781;
import '../features/authentication/domain/repositories/auth_repository.dart'
    as _i716;
import '../features/authentication/presentation/bloc/auth_bloc.dart' as _i191;
import '../features/quiz/data/datasource/remote/quiz_remote_data_source.dart'
    as _i982;
import '../features/quiz/data/repositories/quiz_repository_impl.dart' as _i719;
import '../features/quiz/domain/repositories/quiz_repository.dart' as _i741;
import '../features/quiz/presentation/bloc/quiz_bloc.dart' as _i942;
import 'injection.dart' as _i464;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i862.ErrorInterceptor>(() => _i862.ErrorInterceptor());
    gh.lazySingleton<_i464.LoggingInterceptor>(
      () => _i464.LoggingInterceptor(),
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i223.SocketService>(() => _i223.MockSocketServiceImpl());
    gh.lazySingleton<_i497.TokenManager>(
      () => _i497.TokenManagerImpl(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i290.ApiInterceptor>(
      () => _i290.ApiInterceptor(gh<_i497.TokenManager>()),
    );
    gh.lazySingleton<_i652.SocketManager>(
      () => _i652.SocketManager(gh<_i497.TokenManager>()),
    );
    gh.lazySingleton<_i510.ApiClient>(
      () => _i510.ApiClient(
        gh<_i464.LoggingInterceptor>(),
        gh<_i862.ErrorInterceptor>(),
        gh<_i290.ApiInterceptor>(),
      ),
    );
    gh.lazySingleton<_i917.AuthRemoteDataSource>(
      () => _i917.AuthRemoteDataSourceImpl(gh<_i510.ApiClient>()),
    );
    gh.lazySingleton<_i982.QuizRemoteDataSource>(
      () => _i982.QuizRemoteDataSourceImpl(gh<_i510.ApiClient>()),
    );
    gh.lazySingleton<_i716.AuthRepository>(
      () => _i781.AuthRepositoryImpl(
        gh<_i917.AuthRemoteDataSource>(),
        gh<_i497.TokenManager>(),
      ),
    );
    gh.factory<_i191.AuthBloc>(
      () =>
          _i191.AuthBloc(gh<_i716.AuthRepository>(), gh<_i497.TokenManager>()),
    );
    gh.lazySingleton<_i741.QuizRepository>(
      () => _i719.QuizRepositoryImpl(
        gh<_i982.QuizRemoteDataSource>(),
        gh<_i652.SocketManager>(),
        gh<_i497.TokenManager>(),
      ),
    );
    gh.factory<_i942.QuizBloc>(
      () => _i942.QuizBloc(gh<_i741.QuizRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i464.RegisterModule {}
