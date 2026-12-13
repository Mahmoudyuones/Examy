import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'config/bloc_observer/app_bloc_observer.dart';
import 'config/di/di.dart';
import 'config/dio_module/auth_interceptor.dart';
import 'config/services/token_service.dart';
import 'examy_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await configureDependencies();
  await _restoreSession();
  runApp(const ExamyApp());
}

/// Keeps the user signed in after a restart: the token saved by sign in or
/// sign up is loaded back into the interceptor that attaches it to requests.
Future<void> _restoreSession() async {
  final token = await getIt<TokenService>().getToken();
  if (token != null && token.isNotEmpty) {
    getIt<AuthInterceptor>().setToken(token);
  }
}
