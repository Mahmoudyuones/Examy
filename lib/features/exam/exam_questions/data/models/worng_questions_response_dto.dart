import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'worng_questions_response_dto.freezed.dart';
part 'worng_questions_response_dto.g.dart';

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
