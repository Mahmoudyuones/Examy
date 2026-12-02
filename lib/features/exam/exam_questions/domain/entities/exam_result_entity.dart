import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_result_entity.freezed.dart';

@freezed
abstract class ExamResultEntity with _$ExamResultEntity {
  const factory ExamResultEntity({
    required int correct,
    required int wrong,
    required double percentage,
    required List<WrongQuestions> wrongQuestions,
    required List<CorrectQuestions> correctQuestions,
  }) = _ExamResultEntity;
}

@freezed
abstract class WrongQuestions with _$WrongQuestions {
  const factory WrongQuestions({
    required String questionId,
    required String questionText,
    required String inCorrectAnswer,
    required String correctAnswer,
  }) = _WrongQuestions;
}

@freezed
abstract class CorrectQuestions with _$CorrectQuestions {
  const factory CorrectQuestions({
    required String questionId,
    required String questionText,
    required String correctAnswer,
  }) = _CorrectQuestions;
}
