import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/validators/app_validators.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();
  final passwordKey = GlobalKey<FormFieldState<String>>();
  bool _isFormValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(UiStrings.signUp),
        titleSpacing: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            onChanged: () {
              final isValid = formKey.currentState?.validate() ?? false;
              if (isValid != _isFormValid) {
                setState(() => _isFormValid = isValid);
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  textInputAction: TextInputAction.next,
                  validator: AppValidators.validateRequired,
                  decoration: InputDecoration(
                    labelText: UiStrings.userName,
                    hintText: UiStrings.enterYourUserName,
                  ),
                ),
                SizedBox(height: 24.h),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        validator: AppValidators.validateRequired,
                        decoration: InputDecoration(
                          labelText: UiStrings.firstName,
                          hintText: UiStrings.enterYourFirstName,
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: TextFormField(
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        validator: AppValidators.validateRequired,
                        decoration: InputDecoration(
                          labelText: UiStrings.lastName,
                          hintText: UiStrings.enterYourLastName,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),

                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  validator: AppValidators.validateEmail,
                  decoration: const InputDecoration(
                    labelText: UiStrings.email,
                    hintText: UiStrings.enterYourEmail,
                  ),
                ),
                SizedBox(height: 24.h),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        key: passwordKey,
                        obscureText: true,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        validator: AppValidators.validatePassword,
                        decoration: const InputDecoration(
                          labelText: UiStrings.password,
                          hintText: UiStrings.enterYourPassword,
                          errorMaxLines: 3,
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: TextFormField(
                        obscureText: true,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        validator: (value) =>
                            AppValidators.validateConfirmPassword(
                              value,
                              passwordKey.currentState?.value,
                            ),
                        decoration: const InputDecoration(
                          labelText: UiStrings.confirmPassword,
                          hintText: UiStrings.confirmPassword,
                          errorMaxLines: 3,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),

                TextFormField(
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  validator: AppValidators.validatePhoneNumber,
                  decoration: InputDecoration(
                    labelText: UiStrings.phoneNumber,
                    hintText: UiStrings.enterPhoneNumber,
                  ),
                ),
                SizedBox(height: 48.h),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isFormValid
                        ? AppColors.primary
                        : Colors.grey,
                  ),
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      // TODO: Call your signup logic.
                    }
                  },
                  child: Text(UiStrings.signUp),
                ),
                SizedBox(height: 12.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      UiStrings.alreadyHaveAccount,
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // TODO: Navigate to your login route.
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        UiStrings.login,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 16.sp,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
