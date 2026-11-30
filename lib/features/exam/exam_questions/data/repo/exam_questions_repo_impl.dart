import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/exam/exam_questions/data/data_source/exam_questions_remote_data_source.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/questions_response_dto.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/repo/exam_questions_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ExamQuestionsRepo)
class ExamQuestionsRepoImpl implements ExamQuestionsRepo {
  final ExamQuestionsRemoteDataSource examQuestionsRemoteDataSource;

  ExamQuestionsRepoImpl({required this.examQuestionsRemoteDataSource});

  @override
  Future<BaseResponse<List<QuestionEntity>>> getExamQuestions(
    String examId,
  ) async {
    final response = await examQuestionsRemoteDataSource.getExamQuestions(
      examId,
    );
    switch (response) {
      case SuccessBaseResponse<QuestionsResponseDto>():
        return SuccessBaseResponse(data: response.data.toDomain());
      case ErrorBaseResponse<QuestionsResponseDto>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }
}
