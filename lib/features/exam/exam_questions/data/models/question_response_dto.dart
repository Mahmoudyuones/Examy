import 'package:examy_app/features/exam/exam_questions/data/models/answer_response_dto.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_response_dto.freezed.dart';
part 'question_response_dto.g.dart';

@freezed
abstract class QuestionDto with _$QuestionDto {
  const QuestionDto._();

  const factory QuestionDto({
    @JsonKey(name: '_id') String? id,
    String? question,
    String? type,
    List<AnswerDto>? answers,
  }) = _QuestionDto;

  factory QuestionDto.fromJson(Map<String, dynamic> json) =>
      _$QuestionDtoFromJson(json);

  QuestionEntity toDomain() => QuestionEntity(
    id: id ?? '',
    text: question ?? '',
    type: type == 'single_choice'
        ? QuestionType.singleChoice
        : QuestionType.multipleChoice,
    answers: (answers ?? []).map((a) => a.toDomain()).toList(),
  );
}
