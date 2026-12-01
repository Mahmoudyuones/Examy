import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/forget_password_cubit/forget_password_view_model.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_code_cubit/reset_code_view_model.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_password_cubit/reset_password_view_model.dart';
import 'package:examy_app/features/auth/forget_password/presentation/screens/forget_password_screen.dart';
import 'package:examy_app/features/auth/forget_password/presentation/screens/reset_code_screen.dart';
import 'package:examy_app/features/auth/forget_password/presentation/screens/reset_password_screen.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/cubit/exam_questions_view_model.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/screens/exam_questions_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.examQuestions,
  debugLogDiagnostics: true,
  routes: [
    // GoRoute(
    //   path: '/login',
    //   name: 'login',
    //   builder: (context, state) => const LoginScreen(),
    // ),
    // GoRoute(
    //   path: '/',
    //   name: 'home',
    //   builder: (context, state) => const HomeScreen(),
    // ),

    GoRoute(
      path: AppRoutes.forgetPassword,
      name: 'forgetPassword',
      builder: (context, state) => BlocProvider(
        create: (context) => getIt<ForgetPasswordViewModel>(),
        child: const ForgetPasswordScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.emailVerification,
      name: 'emailVerification',
      builder: (context, state) => BlocProvider(
        create: (context) => getIt<ResetCodeViewModel>(),
        child: ResetCodeScreen(email: "yusuf@example.com"),
      ),
    ),
    GoRoute(
      path: AppRoutes.resetPassword,
      name: 'resetPassword',
      builder: (context, state) => BlocProvider(
        create: (context) => getIt<ResetPasswordViewModel>(),
        child: ResetPasswordScreen(email: "yusuf@example.com"),
      ),
    ),
    GoRoute(
      path: AppRoutes.examQuestions,
      name: 'examQuestions',
      builder: (context, state) => BlocProvider(
        create: (context) =>
            getIt<ExamQuestionsViewModel>()
              ..startExam("69d980147c82914570305df7", 20),
        child: const ExamQuestionsScreen(),
      ),
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
);
