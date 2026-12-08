import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:examy_app/features/auth/sign_up/domain/usecase/sign_up_usecase.dart';
import 'package:examy_app/features/auth/sign_up/presentation/cubit/sign_up_cubit/sign_up_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'sign_up_state.dart';

@injectable
class SignUpViewModel extends Cubit<SignUpState> {
  final SignUpUsecase _signUpUsecase;

  SignUpViewModel({required this._signUpUsecase}) : super(const SignUpState());

  void doEvent(SignUpEvent event) {
    switch (event) {
      case SignUp(
        :final username,
        :final firstName,
        :final lastName,
        :final email,
        :final password,
        :final rePassword,
        :final phoneNumber,
      ):
        _signUp(
          username,
          firstName,
          lastName,
          email,
          password,
          rePassword,
          phoneNumber,
        );
    }
  }

  Future<void> _signUp(
    String username,
    String firstName,
    String lastName,
    String email,
    String password,
    String rePassword,
    String phoneNumber,
  ) async {
    emit(
      state.copyWith(
        signUpState: const BaseState<AuthUserEntity>(isLoading: true),
      ),
    );

    final response = await _signUpUsecase.signUp(
      username: username,
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
      rePassword: rePassword,
      phoneNumber: phoneNumber,
    );

    switch (response) {
      case SuccessBaseResponse(:final data):
        emit(
          state.copyWith(
            signUpState: BaseState<AuthUserEntity>(
              data: data,
              isLoading: false,
            ),
          ),
        );
      case ErrorBaseResponse(:final errMessage):
        emit(
          state.copyWith(
            signUpState: BaseState<AuthUserEntity>(
              isLoading: false,
              errorMessage: errMessage,
            ),
          ),
        );
    }
  }
}
