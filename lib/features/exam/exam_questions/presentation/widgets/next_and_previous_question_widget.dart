import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class NextAndPreviousQuestionWidget extends StatelessWidget {
  const NextAndPreviousQuestionWidget({
    super.key,
    this.onPrevious,
    this.onNext,
    required this.isFirst,
    required this.isLast,
    required this.canGoNext,
  });

  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final bool isFirst;
  final bool isLast;
  final bool canGoNext;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: !isFirst
              ? ElevatedButton(
                  onPressed: onPrevious,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      side: BorderSide(color: AppColors.blue, width: 1.w),
                    ),
                  ),
                  child: Text(
                    AppStrings.back,
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.black,
                    ),
                  ),
                )
              : SizedBox.shrink(),
        ),

        Gap(16.w),

        Expanded(
          child: ElevatedButton(
            onPressed: canGoNext ? onNext : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blue,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
                side: BorderSide(color: AppColors.blue, width: 1.w),
              ),
            ),
            child: Text(
              isLast ? AppStrings.submit : AppStrings.next,
              style: textTheme.labelMedium?.copyWith(color: AppColors.white),
            ),
          ),
        ),
      ],
    );
  }
}
