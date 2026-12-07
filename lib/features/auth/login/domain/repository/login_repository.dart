import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/login/domain/entities/login_params.dart';

abstract interface class LoginRepository {
  Future<BaseResponse<void>> login(LoginParams request);
}
