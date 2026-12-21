import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.user});

  final AuthUserEntity? user;

  static const _featuredExamId = '69d980147c82914570305df7';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Examy')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Welcome to Examy',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () =>
                    context.push('${AppRoutes.examQuestions}/$_featuredExamId'),
                icon: const Icon(Icons.quiz_outlined),
                label: const Text(AppStrings.exam),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => context.push(AppRoutes.profile, extra: user),
                icon: const Icon(Icons.person_outline),
                label: const Text(AppStrings.profile),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.push(AppRoutes.signIn),
                child: const Text(AppStrings.login),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
