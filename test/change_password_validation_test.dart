import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/features/profile_tap/presentation/view_models/profile_cubit/profile_cubit.dart';
import 'package:examy_app/features/profile_tap/presentation/views/widgets/change_password_view_body.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('new password validates as the user types', (tester) async {
    await configureDependencies();
    addTearDown(() => getIt.reset());

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, child) => MaterialApp(
          home: Scaffold(
            body: BlocProvider(
              create: (_) => getIt<ProfileCubit>(),
              child: const ChangePasswordViewBody(),
            ),
          ),
        ),
      ),
    );

    expect(find.text(AppStrings.passwordNotValid), findsNothing);
    await tester.enterText(find.byType(TextFormField).at(1), 'a');
    await tester.pump();

    expect(find.text(AppStrings.passwordNotValid), findsOneWidget);
  });
}
