import 'package:examy_app/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class AnswerOptionWidget extends StatelessWidget {
  const AnswerOptionWidget({
    super.key,
    required this.isSelected,
    required this.multiple,
    required this.answer,
    this.onTap,
  });

  final bool isSelected;
  final bool multiple;
  final String answer;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      elevation: 0,
      color: AppColors.lightBlue,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Row(
            children: [
              Icon(
                multiple
                    ? (isSelected
                          ? Icons.check_box
                          : Icons.check_box_outline_blank)
                    : (isSelected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked),
                color: AppColors.blue,
              ),
              Gap(15.w),
              Expanded(child: Text(answer, style: textStyle.bodyMedium)),
            ],
          ),
        ),
      ),
    );
  }
}
