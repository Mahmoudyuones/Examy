import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_answers_response_dto.freezed.dart';
part 'check_answers_response_dto.g.dart';

@freezed
abstract class CheckAnswersResponseDto with _$CheckAnswersResponseDto {
  const CheckAnswersResponseDto._();

  const factory CheckAnswersResponseDto({
    String? message,
    int? correct,
    int? wrong,
    String? total,
    @JsonKey(name: 'WrongQuestions')
    required List<WrongQuestionsDto> wrongQuestions,
    required List<CorrectQuestionsDto> correctQuestions,
  }) = _CheckAnswersResponseDto;

  factory CheckAnswersResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CheckAnswersResponseDtoFromJson(json);

  ExamResultEntity toDomain(int totalQuestions) {
    final c = correct ?? 0;
    return ExamResultEntity(
      correct: c,
      wrong: totalQuestions - c,
      percentage: totalQuestions == 0 ? 0 : (c / totalQuestions * 100),
      wrongQuestions: wrongQuestions.map((q) => q.toDomain()).toList(),
      correctQuestions: correctQuestions.map((q) => q.toDomain()).toList(),
    );
  }
}

@freezed
abstract class WrongQuestionsDto with _$WrongQuestionsDto {
  const WrongQuestionsDto._();
  const factory WrongQuestionsDto({
    @JsonKey(name: "QID") required String id,
    @JsonKey(name: "Question") required String question,
    required String inCorrectAnswer,
    required String correctAnswer,
  }) = _WrongQuestionsDto;

  factory WrongQuestionsDto.fromJson(Map<String, dynamic> json) =>
      _$WrongQuestionsDtoFromJson(json);

  WrongQuestions toDomain() {
    return WrongQuestions(
      questionId: id,
      questionText: question,
      inCorrectAnswer: inCorrectAnswer,
      correctAnswer: correctAnswer,
    );
  }
}

@freezed
abstract class CorrectQuestionsDto with _$CorrectQuestionsDto {
  const CorrectQuestionsDto._();
  const factory CorrectQuestionsDto({
    @JsonKey(name: "QID") required String id,
    @JsonKey(name: "Question") required String question,
    required String correctAnswer,
  }) = _CorrectQuestionsDto;

  factory CorrectQuestionsDto.fromJson(Map<String, dynamic> json) =>
      _$CorrectQuestionsDtoFromJson(json);

  CorrectQuestions toDomain() {
    return CorrectQuestions(
      questionId: id,
      questionText: question,
      correctAnswer: correctAnswer,
    );
  }
}
