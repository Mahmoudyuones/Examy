import 'package:examy_app/features/exam/exam_questions/domain/entities/answer_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'answer_response_dto.freezed.dart';
part 'answer_response_dto.g.dart';

@freezed
abstract class AnswerDto with _$AnswerDto {
  const AnswerDto._();

  const factory AnswerDto({String? answer, String? key}) = _AnswerDto;

  factory AnswerDto.fromJson(Map<String, dynamic> json) =>
      _$AnswerDtoFromJson(json);

  AnswerEntity toDomain() => AnswerEntity(key: key ?? '', text: answer ?? '');
}
