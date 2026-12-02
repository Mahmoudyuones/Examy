import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/exam/exam_questions/data/data_source/check_answers_remote_data_source.dart';
import 'package:examy_app/features/exam/exam_questions/data/data_source/exam_questions_remote_data_source.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/check_answers_request_dto.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/check_answers_response_dto.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/questions_response_dto.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/check_answers_request_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/repo/exam_questions_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ExamQuestionsRepo)
class ExamQuestionsRepoImpl implements ExamQuestionsRepo {
  final ExamQuestionsRemoteDataSource examQuestionsRemoteDataSource;
  final CheckAnswersRemoteDataSource checkAnswersRemoteDataSource;

  ExamQuestionsRepoImpl({
    required this.examQuestionsRemoteDataSource,
    required this.checkAnswersRemoteDataSource,
  });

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

  @override
  Future<BaseResponse<ExamResultEntity>> checkAnswers(
    CheckAnswersRequestEntity request,
  ) async {
    if (request.answers.isEmpty) {
      return SuccessBaseResponse(
        data: ExamResultEntity(
          correct: 0,
          wrong: 0,
          percentage: 0,
          wrongQuestions: [],
          correctQuestions: [],
        ),
      );
    }
    final response = await checkAnswersRemoteDataSource.checkAnswers(
      CheckAnswersRequestDto.fromEntity(request),
    );

    switch (response) {
      case SuccessBaseResponse<CheckAnswersResponseDto>():
        return SuccessBaseResponse(
          data: response.data.toDomain(request.totalQuestions),
        );
      case ErrorBaseResponse<CheckAnswersResponseDto>():
        return ErrorBaseResponse.fromErrorMsg(response.errMessage);
    }
  }
}
