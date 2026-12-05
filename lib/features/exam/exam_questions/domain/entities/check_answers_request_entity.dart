import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_answers_request_entity.freezed.dart';

@freezed
abstract class CheckAnswersRequestEntity with _$CheckAnswersRequestEntity {
  const factory CheckAnswersRequestEntity({
    required List<SubmittedAnswerEntity> answers,
    required int time,
    required int totalQuestions,
  }) = _CheckAnswersEntity;
}

@freezed
abstract class SubmittedAnswerEntity with _$SubmittedAnswerEntity {
  const factory SubmittedAnswerEntity({
    required String questionId,
    required String selectedAnswer,
  }) = _SubmittedAnswerEntity;
}
