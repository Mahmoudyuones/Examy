import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'correct_questions_response_dto.freezed.dart';
part 'correct_questions_response_dto.g.dart';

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
