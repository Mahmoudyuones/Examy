import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/question_entity.dart';

part 'questions_response_dto.freezed.dart';
part 'questions_response_dto.g.dart';

@freezed
abstract class QuestionsResponseDto with _$QuestionsResponseDto {
  const QuestionsResponseDto._();

  const factory QuestionsResponseDto({
    String? message,
    List<QuestionDto>? questions,
  }) = _QuestionsResponseDto;

  factory QuestionsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$QuestionsResponseDtoFromJson(json);

  List<QuestionEntity> toDomain() =>
      (questions ?? []).map((q) => q.toDomain()).toList();
}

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

@freezed
abstract class AnswerDto with _$AnswerDto {
  const AnswerDto._();

  const factory AnswerDto({String? answer, String? key}) = _AnswerDto;

  factory AnswerDto.fromJson(Map<String, dynamic> json) =>
      _$AnswerDtoFromJson(json);

  AnswerEntity toDomain() => AnswerEntity(key: key ?? '', text: answer ?? '');
}
