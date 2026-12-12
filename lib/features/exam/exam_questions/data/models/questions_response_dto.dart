import 'package:examy_app/features/exam/exam_questions/data/models/question_response_dto.dart';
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
