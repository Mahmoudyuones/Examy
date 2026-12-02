// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/forget_password/api/api_client/api_client.dart'
    as _i559;
import '../../features/auth/forget_password/api/data_source/forget_password_remote_data_source_impl.dart'
    as _i159;
import '../../features/auth/forget_password/data/data_source/forget_password_remote_data_source.dart'
    as _i951;
import '../../features/auth/forget_password/data/repo/forget_password_repo_impl.dart'
    as _i610;
import '../../features/auth/forget_password/domain/repo/forget_password_repo.dart'
    as _i484;
import '../../features/auth/forget_password/domain/usecase/forget_password_usecase.dart'
    as _i930;
import '../../features/auth/forget_password/domain/usecase/reset_code_usecase.dart'
    as _i467;
import '../../features/auth/forget_password/domain/usecase/reset_password_usecase.dart'
    as _i383;
import '../../features/auth/forget_password/presentation/cubit/forget_password_cubit/forget_password_view_model.dart'
    as _i902;
import '../../features/auth/forget_password/presentation/cubit/reset_code_cubit/reset_code_view_model.dart'
    as _i425;
import '../../features/auth/forget_password/presentation/cubit/reset_password_cubit/reset_password_view_model.dart'
    as _i619;
import '../../features/auth/login/api/api_client/login_api_client.dart' as _i32;
import '../../features/auth/login/api/data_sources/local/local_login_data_source_impl.dart'
    as _i654;
import '../../features/auth/login/api/data_sources/remote/remote_login_data_source_impl.dart'
    as _i793;
import '../../features/auth/login/data/datasources/local/local_login_data_source.dart'
    as _i326;
import '../../features/auth/login/data/datasources/remote/remote_login_data_source.dart'
    as _i842;
import '../../features/auth/login/data/repository/login_repository_impl.dart'
    as _i206;
import '../../features/auth/login/domain/repository/login_repository.dart'
    as _i354;
import '../../features/auth/login/domain/usecases/login_use_case.dart' as _i316;
import '../../features/exam/exam_questions/api/api_client/exam_questions_api_client.dart'
    as _i891;
import '../../features/exam/exam_questions/api/data_source/check_answers_remote_data_source_impl.dart'
    as _i261;
import '../../features/exam/exam_questions/api/data_source/exam_questions_remote_data_source_impl.dart'
    as _i14;
import '../../features/exam/exam_questions/data/data_source/check_answers_remote_data_source.dart'
    as _i475;
import '../../features/exam/exam_questions/data/data_source/exam_questions_remote_data_source.dart'
    as _i309;
import '../../features/exam/exam_questions/data/repo/exam_questions_repo_impl.dart'
    as _i557;
import '../../features/exam/exam_questions/domain/repo/exam_questions_repo.dart'
    as _i409;
import '../../features/exam/exam_questions/domain/usecase/check_answers_usecase.dart'
    as _i533;
import '../../features/exam/exam_questions/domain/usecase/exam_questions_usecase.dart'
    as _i476;
import '../../features/exam/exam_questions/presentation/cubit/exam_questions_view_model.dart'
    as _i334;
import '../dio_module/auth_interceptor.dart' as _i815;
import '../dio_module/dio_module.dart' as _i773;
import '../dio_module/logger_interceptor.dart' as _i754;
import '../services/session_manager.dart' as _i118;
import '../services/storage_module.dart' as _i112;
import '../services/token_service.dart' as _i227;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    final dioModule = _$DioModule();
    gh.singleton<_i815.AuthInterceptor>(() => _i815.AuthInterceptor());
    gh.singleton<_i754.LoggerInterceptor>(() => _i754.LoggerInterceptor());
    gh.singleton<_i118.SessionManager>(
      () => _i118.SessionManager(),
      dispose: (i) => i.dispose(),
    );
    gh.singleton<_i558.FlutterSecureStorage>(() => storageModule.secureStorage);
    gh.singleton<_i227.TokenService>(
      () => _i227.TokenService(gh<_i558.FlutterSecureStorage>()),
    );
    gh.singleton<_i326.LocalLoginDataSource>(
      () => _i654.LocalLoginDataSourceImpl(gh<_i227.TokenService>()),
    );
    gh.singleton<_i361.Dio>(
      () => dioModule.dio(
        gh<_i815.AuthInterceptor>(),
        gh<_i754.LoggerInterceptor>(),
      ),
    );
    gh.lazySingleton<_i559.ForgetPasswordClient>(
      () => _i559.ForgetPasswordClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i891.ExamQuestionsApiClient>(
      () => _i891.ExamQuestionsApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i32.LoginApiClient>(() => _i32.LoginApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i475.CheckAnswersRemoteDataSource>(
      () => _i261.CheckAnswersRemoteDataSourceImpl(
        examQuestionsApiClient: gh<_i891.ExamQuestionsApiClient>(),
      ),
    );
    gh.lazySingleton<_i951.ForgetPasswordRemoteDataSource>(
      () => _i159.ForgetPasswordRemoteDataSourceImpl(
        forgetPasswordClient: gh<_i559.ForgetPasswordClient>(),
      ),
    );
    gh.lazySingleton<_i484.ForgetPasswordRepo>(
      () => _i610.ForgetPasswordRepoImpl(
        remoteDataSource: gh<_i951.ForgetPasswordRemoteDataSource>(),
      ),
    );
    gh.factory<_i842.RemoteLoginDataSource>(
      () => _i793.RemoteLoginDataSourceImpl(gh<_i32.LoginApiClient>()),
    );
    gh.factory<_i383.ResetPasswordUsecase>(
      () => _i383.ResetPasswordUsecase(gh<_i484.ForgetPasswordRepo>()),
    );
    gh.lazySingleton<_i309.ExamQuestionsRemoteDataSource>(
      () => _i14.ExamQuestionsRemoteDataSourceImpl(
        gh<_i891.ExamQuestionsApiClient>(),
      ),
    );
    gh.factory<_i467.ResetCodeUsecase>(
      () =>
          _i467.ResetCodeUsecase(resetCodeRepo: gh<_i484.ForgetPasswordRepo>()),
    );
    gh.factory<_i619.ResetPasswordViewModel>(
      () => _i619.ResetPasswordViewModel(
        resetPasswordUsecase: gh<_i383.ResetPasswordUsecase>(),
      ),
    );
    gh.singleton<_i354.LoginRepository>(
      () => _i206.LoginRepositoryImpl(
        remoteDataSource: gh<_i842.RemoteLoginDataSource>(),
        localDataSource: gh<_i326.LocalLoginDataSource>(),
      ),
    );
    gh.factory<_i930.ForgetPasswordUsecase>(
      () => _i930.ForgetPasswordUsecase(
        forgetPasswordRepo: gh<_i484.ForgetPasswordRepo>(),
      ),
    );
    gh.factory<_i425.ResetCodeViewModel>(
      () => _i425.ResetCodeViewModel(
        gh<_i467.ResetCodeUsecase>(),
        gh<_i930.ForgetPasswordUsecase>(),
      ),
    );
    gh.factory<_i316.LoginUseCase>(
      () => _i316.LoginUseCase(gh<_i354.LoginRepository>()),
    );
    gh.lazySingleton<_i409.ExamQuestionsRepo>(
      () => _i557.ExamQuestionsRepoImpl(
        examQuestionsRemoteDataSource:
            gh<_i309.ExamQuestionsRemoteDataSource>(),
        checkAnswersRemoteDataSource: gh<_i475.CheckAnswersRemoteDataSource>(),
      ),
    );
    gh.factory<_i902.ForgetPasswordViewModel>(
      () => _i902.ForgetPasswordViewModel(
        forgetPasswordUsecase: gh<_i930.ForgetPasswordUsecase>(),
      ),
    );
    gh.factory<_i533.CheckAnswersUsecase>(
      () => _i533.CheckAnswersUsecase(gh<_i409.ExamQuestionsRepo>()),
    );
    gh.factory<_i476.ExamQuestionsUsecase>(
      () => _i476.ExamQuestionsUsecase(gh<_i409.ExamQuestionsRepo>()),
    );
    gh.factory<_i334.ExamQuestionsViewModel>(
      () => _i334.ExamQuestionsViewModel(
        gh<_i476.ExamQuestionsUsecase>(),
        gh<_i533.CheckAnswersUsecase>(),
      ),
    );
    return this;
  }
}

class _$StorageModule extends _i112.StorageModule {}

class _$DioModule extends _i773.DioModule {}
