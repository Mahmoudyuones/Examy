import 'package:examy_app/features/exam/exam_questions/presentation/widgets/answer_option_widget.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/widgets/next_and_previous_question_widget.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/widgets/question_progress_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class ExamQuestionsScreen extends StatelessWidget {
  const ExamQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Exam', style: textTheme.titleLarge),
        actions: [
          Row(
            children: [
              Icon(Icons.timer),
              Gap(8),
              Text('30:00', style: textTheme.bodyLarge),
              Gap(16),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            QuestionProgressWidget(current: 1, total: 10),
            Gap(32.h),
            Text(
              "Select the correctly punctuated sentence.",
              style: textTheme.bodyLarge,
              textAlign: TextAlign.left,
            ),
            Gap(24.h),
            AnswerOptionWidget(
              isSelected: false,
              multiple: false,
              answer: "Answer 1",
            ),
            Gap(8.h),
            AnswerOptionWidget(
              isSelected: false,
              multiple: false,
              answer: "Answer 2",
            ),
            Gap(8.h),
            AnswerOptionWidget(
              isSelected: false,
              multiple: false,
              answer: "Answer 3",
            ),
            Gap(8.h),
            AnswerOptionWidget(
              isSelected: false,
              multiple: false,
              answer: "Answer 4",
            ),
            Gap(80.h),
            NextAndPreviousQuestionWidget(),
          ],
        ),
      ),
    );
  }
}
