import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/login/domain/entities/login_params.dart';
import 'package:examy_app/features/auth/login/domain/repository/login_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase {
  final LoginRepository _loginRepository;
  LoginUseCase(this._loginRepository);
  Future<BaseResponse<void>> call(LoginParams request) =>
      _loginRepository.login(request);
}
