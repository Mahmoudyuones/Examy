import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_entity.freezed.dart';

enum QuestionType { singleChoice, multipleChoice }

@freezed
abstract class QuestionEntity with _$QuestionEntity {
  const factory QuestionEntity({
    required String id,
    required String text,
    required QuestionType type,
    required List<AnswerEntity> answers,
  }) = _QuestionEntity;
}

@freezed
abstract class AnswerEntity with _$AnswerEntity {
  const factory AnswerEntity({required String key, required String text}) =
      _AnswerEntity;
}
