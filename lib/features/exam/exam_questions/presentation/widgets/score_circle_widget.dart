import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ScoreCircleWidget extends StatelessWidget {
  const ScoreCircleWidget({super.key, required this.percentage});

  final double percentage;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 120.r,
      height: 120.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: (percentage / 100).clamp(0.0, 1.0),
              strokeWidth: 6,
              color: colors.primary,
              backgroundColor: colors.error,
            ),
          ),
          Text('${percentage.round()}%', style: textTheme.titleLarge),
        ],
      ),
    );
  }
}
