import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/login/data/datasources/local/local_login_data_source.dart';
import 'package:examy_app/features/auth/login/data/datasources/remote/remote_login_data_source.dart';
import 'package:examy_app/features/auth/login/data/mappers/login_request_mapper.dart';
import 'package:examy_app/features/auth/login/domain/entities/login_request_entity.dart';
import 'package:examy_app/features/auth/login/domain/repository/login_repository.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: LoginRepository)
class LoginRepositoryImpl implements LoginRepository {
  final RemoteLoginDataSource remoteDataSource;
  final LocalLoginDataSource localDataSource;

  LoginRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  @override
  Future<BaseResponse<void>> login(LoginRequestEntity request) async {
    final remoteResponse = await remoteDataSource.login(request.toModel());

    switch (remoteResponse) {
      case SuccessBaseResponse(:final data):
        if (request.isRememberMe) {
          final localResponse = await localDataSource.cacheUserToken(
            token: data.token,
          );
          switch (localResponse) {
            case SuccessBaseResponse():
              return SuccessBaseResponse<void>(data: null);
            case ErrorBaseResponse(:final errMessage):
              return ErrorBaseResponse<void>.fromErrorMsg(errMessage);
          }
        }
        return SuccessBaseResponse<void>(data: null);

      case ErrorBaseResponse(:final errMessage):
        return ErrorBaseResponse<void>.fromErrorMsg(errMessage);
    }
  }
}
