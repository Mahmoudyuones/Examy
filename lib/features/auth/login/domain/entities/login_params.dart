class LoginParams {
  final String email;
  final String password;
  final bool isRememberMe;
  LoginParams({
    required this.email,
    required this.password,
    this.isRememberMe = false,
  });
}
