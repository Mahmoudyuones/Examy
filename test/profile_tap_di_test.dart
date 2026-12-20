import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/features/profile_tap/presentation/view_models/profile_cubit/profile_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('profile cubit resolves from dependency injection', () async {
    await configureDependencies();
    addTearDown(() => getIt.reset());

    expect(getIt<ProfileCubit>(), isA<ProfileCubit>());
  });
}
