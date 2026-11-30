import 'package:examy_app/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class NextAndPreviousQuestionWidget extends StatelessWidget {
  const NextAndPreviousQuestionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: AppColors.blue, width: 1.w),
          ),
          child: TextButton(
            onPressed: () {},
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 8.h),
              child: Text('Back', style: textTheme.labelMedium),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.blue,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: AppColors.blue, width: 1.w),
          ),
          child: TextButton(
            onPressed: () {},
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 8.h),
              child: Text(
                'Next',
                style: textTheme.labelMedium?.copyWith(color: AppColors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
