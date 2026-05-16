import 'package:flutter/material.dart';
import '../models/course_result.dart';

class CourseResultProvider extends ChangeNotifier {
  List<CourseResult> _courseResults = [];
  CourseResult? _lastResult;
  
  Map<String, int> _courseAttempts = {};

  List<CourseResult> get courseResults => _courseResults;
  CourseResult? get lastResult => _lastResult;

  void addCourseResult(CourseResult result) {
    _courseResults.add(result);
    _lastResult = result;
    
    _courseAttempts.update(
      result.courseId,
      (value) => value + 1,
      ifAbsent: () => 1,
    );
    
    notifyListeners();
  }

  List<CourseResult> getCourseResultsByCourseId(String courseId) {
    return _courseResults
        .where((result) => result.courseId == courseId)
        .toList()
        ..sort((a, b) => b.completedAt.compareTo(a.completedAt));
  }

  int getAttemptCount(String courseId) {
    return _courseAttempts[courseId] ?? 0;
  }

  int? getBestScore(String courseId) {
    final results = getCourseResultsByCourseId(courseId);
    if (results.isEmpty) return null;
    return results.map((r) => r.score).reduce((a, b) => a > b ? a : b);
  }

  double? getAverageScore(String courseId) {
    final results = getCourseResultsByCourseId(courseId);
    if (results.isEmpty) return null;
    final sum = results.fold<int>(0, (prev, result) => prev + result.score);
    return sum / results.length;
  }

  void clearResults() {
    _courseResults.clear();
    _lastResult = null;
    _courseAttempts.clear();
    notifyListeners();
  }
}
