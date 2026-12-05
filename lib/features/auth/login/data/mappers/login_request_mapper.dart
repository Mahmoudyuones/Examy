import 'package:examy_app/features/auth/login/data/models/login_request_model.dart';
import 'package:examy_app/features/auth/login/domain/entities/login_request_entity.dart';

extension LoginRequestEntityMapper on LoginRequestEntity {
  LoginRequestModel toModel() {
    return LoginRequestModel(email: email, password: password);
  }
}
