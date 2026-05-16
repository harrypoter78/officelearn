class CourseResult {
  final String id;
  final String courseId;
  final String courseTitle;
  final int score;
  final int attemptNumber;
  final int totalQuestions;
  final int correctAnswers;
  final int wrongAnswers;
  final int timeTakenSeconds;
  final bool isPassed;
  final DateTime completedAt;

  CourseResult({
    required this.id,
    required this.courseId,
    required this.courseTitle,
    required this.score,
    required this.attemptNumber,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.timeTakenSeconds,
    required this.isPassed,
    required this.completedAt,
  });

  CourseResult copyWith({
    String? id,
    String? courseId,
    String? courseTitle,
    int? score,
    int? attemptNumber,
    int? totalQuestions,
    int? correctAnswers,
    int? wrongAnswers,
    int? timeTakenSeconds,
    bool? isPassed,
    DateTime? completedAt,
  }) {
    return CourseResult(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      courseTitle: courseTitle ?? this.courseTitle,
      score: score ?? this.score,
      attemptNumber: attemptNumber ?? this.attemptNumber,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      wrongAnswers: wrongAnswers ?? this.wrongAnswers,
      timeTakenSeconds: timeTakenSeconds ?? this.timeTakenSeconds,
      isPassed: isPassed ?? this.isPassed,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
