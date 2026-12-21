import 'package:examy_app/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class QuestionProgressWidget extends StatelessWidget {
  const QuestionProgressWidget({
    super.key,
    required this.current,
    required this.total,
  });

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Question $current of $total'),
        Gap(8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: LinearProgressIndicator(
            value: current / total,
            color: AppColors.blue,
            backgroundColor: AppColors.lightGrey,
          ),
        ),
      ],
    );
  }
}
