import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/questions_response_dto.dart';

abstract interface class ExamQuestionsRemoteDataSource {
  Future<BaseResponse<QuestionsResponseDto>> getExamQuestions(String examId);
}
