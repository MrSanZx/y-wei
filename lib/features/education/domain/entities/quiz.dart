import 'package:equatable/equatable.dart';

/// Quiz entity for educational quizzes
/// Scoring is read-only - managed by admin system
class Quiz extends Equatable {
  final String id;
  final String title;
  final String description;
  final String category;
  final List<QuizQuestion> questions;
  final int totalPoints;
  final int passingScore;
  final int? userScore;
  final bool isCompleted;
  final String difficulty;

  const Quiz({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.questions,
    required this.totalPoints,
    required this.passingScore,
    this.userScore,
    required this.isCompleted,
    required this.difficulty,
  });

  /// Get number of questions
  int get questionCount => questions.length;

  /// Check if user passed the quiz
  bool get hasPassed {
    if (userScore == null) return false;
    return userScore! >= passingScore;
  }

  /// Get score percentage
  double get scorePercentage {
    if (userScore == null) return 0;
    return (userScore! / totalPoints) * 100;
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    category,
    questions,
    totalPoints,
    passingScore,
    userScore,
    isCompleted,
    difficulty,
  ];
}

/// Quiz question entity
class QuizQuestion extends Equatable {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String? explanation;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    this.explanation,
  });

  /// Get correct answer text
  String get correctAnswer => options[correctIndex];

  @override
  List<Object?> get props => [id, question, options, correctIndex, explanation];
}
