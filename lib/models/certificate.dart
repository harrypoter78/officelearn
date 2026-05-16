class Certificate {
  final String id;
  final String certificationId;
  final String courseId;
  final String courseTitle;
  final String userName;
  final String issuer;
  final DateTime completedAt;
  final DateTime validityEndDate;
  final int score;
  final bool isPassed;
  final List<String> skillsLearned;
  final String? imageUrl;
  final DateTime? downloadedAt;
  final DateTime? sharedAt;

  Certificate({
    required this.id,
    required this.certificationId,
    required this.courseId,
    required this.courseTitle,
    required this.userName,
    required this.issuer,
    required this.completedAt,
    required this.validityEndDate,
    required this.score,
    required this.isPassed,
    required this.skillsLearned,
    this.imageUrl,
    this.downloadedAt,
    this.sharedAt,
  });

  Certificate copyWith({
    String? id,
    String? certificationId,
    String? courseId,
    String? courseTitle,
    String? userName,
    String? issuer,
    DateTime? completedAt,
    DateTime? validityEndDate,
    int? score,
    bool? isPassed,
    List<String>? skillsLearned,
    String? imageUrl,
    DateTime? downloadedAt,
    DateTime? sharedAt,
  }) {
    return Certificate(
      id: id ?? this.id,
      certificationId: certificationId ?? this.certificationId,
      courseId: courseId ?? this.courseId,
      courseTitle: courseTitle ?? this.courseTitle,
      userName: userName ?? this.userName,
      issuer: issuer ?? this.issuer,
      completedAt: completedAt ?? this.completedAt,
      validityEndDate: validityEndDate ?? this.validityEndDate,
      score: score ?? this.score,
      isPassed: isPassed ?? this.isPassed,
      skillsLearned: skillsLearned ?? this.skillsLearned,
      imageUrl: imageUrl ?? this.imageUrl,
      downloadedAt: downloadedAt ?? this.downloadedAt,
      sharedAt: sharedAt ?? this.sharedAt,
    );
  }
}
