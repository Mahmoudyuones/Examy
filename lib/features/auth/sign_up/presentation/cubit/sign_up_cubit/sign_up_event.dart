sealed class SignUpEvent {}

class SignUp extends SignUpEvent {
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String rePassword;
  final String phoneNumber;

  SignUp({
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.rePassword,
    required this.phoneNumber,
  });
}
