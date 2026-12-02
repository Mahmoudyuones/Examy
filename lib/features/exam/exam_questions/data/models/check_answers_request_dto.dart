import 'package:examy_app/features/exam/exam_questions/domain/entities/check_answers_request_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_answers_request_dto.freezed.dart';
part 'check_answers_request_dto.g.dart';

@freezed
abstract class CheckAnswersRequestDto with _$CheckAnswersRequestDto {
  const CheckAnswersRequestDto._();

  @JsonSerializable(explicitToJson: true)
  const factory CheckAnswersRequestDto({
    required List<SubmittedAnswerDto> answers,
    required int time,
  }) = _CheckAnswersRequestDto;

  factory CheckAnswersRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CheckAnswersRequestDtoFromJson(json);
  factory CheckAnswersRequestDto.fromEntity(CheckAnswersRequestEntity entity) =>
      CheckAnswersRequestDto(
        answers: entity.answers
            .map(
              (answer) => SubmittedAnswerDto(
                questionId: answer.questionId,
                selectedAnswer: answer.selectedAnswer,
              ),
            )
            .toList(),
        time: entity.time,
      );
}

@freezed
abstract class SubmittedAnswerDto with _$SubmittedAnswerDto {
  const factory SubmittedAnswerDto({
    required String questionId,
    @JsonKey(name: 'correct') required String selectedAnswer,
  }) = _SubmittedAnswerDto;

  factory SubmittedAnswerDto.fromJson(Map<String, dynamic> json) =>
      _$SubmittedAnswerDtoFromJson(json);
}
