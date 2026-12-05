import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/network/safe_api_call.dart';
import 'package:examy_app/features/exam/exam_questions/api/api_client/exam_questions_api_client.dart';
import 'package:examy_app/features/exam/exam_questions/data/data_source/exam_questions_remote_data_source.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/questions_response_dto.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ExamQuestionsRemoteDataSource)
class ExamQuestionsRemoteDataSourceImpl
    implements ExamQuestionsRemoteDataSource {
  final ExamQuestionsApiClient _apiClient;

  ExamQuestionsRemoteDataSourceImpl(this._apiClient);

  @override
  Future<BaseResponse<QuestionsResponseDto>> getExamQuestions(
    String examId,
  ) async {
    return safeCallApi(() => _apiClient.getExamQuestions(examId));
  }
}
