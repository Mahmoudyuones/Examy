import 'package:bloc/bloc.dart';
import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/usecase/exam_questions_usecase.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/cubit/exam_questions_state.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class ExamQuestionsCubit extends Cubit<ExamQuestionsState> {
  final ExamQuestionsUsecase examQuestionsUsecase;
  ExamQuestionsCubit(this.examQuestionsUsecase)
    : super(const ExamQuestionsState());

  Future<void> getQuestions(String examId) async {
    emit(state.copyWith(questionsState: BaseState(isLoading: true)));
    final response = await examQuestionsUsecase.getExamQuestions(examId);

    switch (response) {
      case SuccessBaseResponse<List<QuestionEntity>>():
        emit(
          state.copyWith(
            questionsState: BaseState(isLoading: false, data: response.data),
          ),
        );
      case ErrorBaseResponse<List<QuestionEntity>>(:final errMessage):
        emit(
          state.copyWith(
            questionsState: BaseState(
              isLoading: false,
              errorMessage: errMessage,
            ),
          ),
        );
    }
  }
}
