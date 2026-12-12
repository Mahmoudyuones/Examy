import 'package:examy_app/features/exam/exam_questions/data/models/correct_questions_response_dto.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/worng_questions_response_dto.dart';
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
