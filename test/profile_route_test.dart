import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/config/router/app_router.dart';
import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/features/profile_tap/data/data_source/profile_remote_data_source/profile_remote_data_source_contract.dart';
import 'package:examy_app/features/profile_tap/data/models/change_password_response/change_password_response.dart';
import 'package:examy_app/features/profile_tap/data/models/user_info_response/user.dart';
import 'package:examy_app/features/profile_tap/data/models/user_info_response/user_info_response.dart';
import 'package:examy_app/examy_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the profile screen loads user data when opened', (tester) async {
    await configureDependencies();
    addTearDown(() => getIt.reset());
    final remoteDataSource = _FakeProfileRemoteDataSource();
    await getIt.unregister<ProfileRemoteDataSourceContract>();
    getIt.registerSingleton<ProfileRemoteDataSourceContract>(remoteDataSource);

    appRouter.go(AppRoutes.profile);
    await tester.pumpWidget(const ExamyApp());
    await tester.pumpAndSettle();

    expect(remoteDataSource.profileRequestCount, 1);
    expect(find.text('Profile'), findsOneWidget);
    final avatar = tester.widget<CircleAvatar>(find.byType(CircleAvatar));
    final personIcon = tester.widget<Icon>(find.byIcon(Icons.person));
    expect(personIcon.size!, lessThan(avatar.radius!));
    final usernameField = tester.widget<TextFormField>(
      find.byType(TextFormField).first,
    );
    expect(usernameField.controller?.text, 'fetched-user');
    expect(find.textContaining('Page not found'), findsNothing);

    final updateButtonFinder = find.widgetWithText(
      ElevatedButton,
      AppStrings.update,
    );
    final updateButton = tester.widget<ElevatedButton>(updateButtonFinder);
    expect(updateButton.onPressed, isNull);
    final buttonContext = tester.element(updateButtonFinder);
    expect(
      ElevatedButtonTheme.of(buttonContext).style?.backgroundColor
          ?.resolve({WidgetState.disabled}),
      AppColors.grey,
    );

    final usernameFieldFinder = find.byType(TextFormField).first;
    await tester.enterText(usernameFieldFinder, 'changed-user');
    await tester.pump();
    expect(
      tester.widget<ElevatedButton>(updateButtonFinder).onPressed,
      isNotNull,
    );

    await tester.enterText(usernameFieldFinder, 'fetched-user');
    await tester.pump();
    expect(tester.widget<ElevatedButton>(updateButtonFinder).onPressed, isNull);
  });
}

class _FakeProfileRemoteDataSource implements ProfileRemoteDataSourceContract {
  int profileRequestCount = 0;

  @override
  Future<UserInfoResponse> getUserProfile() async {
    profileRequestCount++;
    return UserInfoResponse(
      user: UserProfileDto(
        username: 'fetched-user',
        firstName: 'Fetched',
        lastName: 'User',
        email: 'fetched@example.com',
        phone: '1234567890',
      ),
    );
  }

  @override
  Future<UserInfoResponse> updateUserProfile(Map<String, dynamic> updateData) {
    return getUserProfile();
  }

  @override
  Future<ChangePasswordResponse> changePassword(
    Map<String, dynamic> passwordData,
  ) async {
    return ChangePasswordResponse(message: 'Password changed');
  }
}
