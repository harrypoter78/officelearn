import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:officelearn/constants/app_colors.dart';
import 'package:officelearn/constants/app_routes.dart';
import 'package:officelearn/models/course_result.dart';
import 'package:officelearn/providers/course_result_provider.dart';
import 'package:officelearn/widgets/common_widgets.dart';

class CourseResultScreen extends StatelessWidget {
  final CourseResult result;

  const CourseResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final isPassed = result.isPassed;
    final percentCorrect = (result.correctAnswers / result.totalQuestions);

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 40),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isPassed
                        ? AppColors.success.withOpacity(0.1)
                        : AppColors.warning.withOpacity(0.1),
                  ),
                  child: Icon(
                    isPassed
                        ? Icons.emoji_events
                        : Icons.sentiment_dissatisfied,
                    size: 60,
                    color: isPassed ? AppColors.success : AppColors.warning,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  isPassed ? 'Luar Biasa!' : 'Coba Lagi',
                  style: GoogleFonts.roboto(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isPassed
                      ? 'Kamu telah menyelesaikan ${result.courseTitle} dengan nilai yang memuaskan!'
                      : 'Nilai kamu masih di bawah standar. Terus belajar dan coba lagi!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(
                    fontSize: 15,
                    color: AppColors.softGrey,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withOpacity(0.06),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      CircularPercentIndicator(
                        radius: 80,
                        lineWidth: 8,
                        percent: percentCorrect.clamp(0, 1).toDouble(),
                        center: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${result.score}',
                              style: GoogleFonts.roboto(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: isPassed
                                    ? AppColors.success
                                    : AppColors.warning,
                              ),
                            ),
                            Text(
                              'Poin',
                              style: GoogleFonts.roboto(
                                fontSize: 12,
                                color: AppColors.softGrey,
                              ),
                            ),
                          ],
                        ),
                        progressColor:
                            isPassed ? AppColors.success : AppColors.warning,
                        backgroundColor: AppColors.lightGrey.withOpacity(0.3),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatColumn(
                            Icons.check_circle,
                            'Benar',
                            result.correctAnswers,
                            AppColors.success,
                          ),
                          _buildStatColumn(
                            Icons.cancel,
                            'Salah',
                            result.wrongAnswers,
                            AppColors.error,
                          ),
                          _buildStatColumn(
                            Icons.timer,
                            'Waktu',
                            result.timeTakenSeconds ~/ 60,
                            AppColors.primaryBlue,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.offWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColors.primaryBlue,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hasil Attempt',
                              style: GoogleFonts.roboto(
                                fontSize: 12,
                                color: AppColors.softGrey,
                              ),
                            ),
                            Text(
                              'Attempt #${result.attemptNumber} - ${result.totalQuestions} Soal',
                              style: GoogleFonts.roboto(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (isPassed) {
                            Navigator.pushReplacementNamed(
                              context,
                              AppRoutes.certificate,
                            );
                          } else {
                            Navigator.pop(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isPassed
                              ? AppColors.success
                              : AppColors.primaryBlue,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Text(
                          isPassed ? 'Lihat Sertifikat' : 'Coba Lagi',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, AppRoutes.home);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 24),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Kembali ke Beranda'),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatColumn(IconData icon, String label, int value, Color color) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          '$value',
          style: GoogleFonts.roboto(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.roboto(
            fontSize: 12,
            color: AppColors.softGrey,
          ),
        ),
      ],
    );
  }
}

class CourseResultHistoryScreen extends StatelessWidget {
  final String courseId;
  final String courseTitle;

  const CourseResultHistoryScreen({
    super.key,
    required this.courseId,
    required this.courseTitle,
  });

  @override
  Widget build(BuildContext context) {
    final resultProvider = context.watch<CourseResultProvider>();
    final results = resultProvider.getCourseResultsByCourseId(courseId);
    final bestScore = resultProvider.getBestScore(courseId);
    final avgScore = resultProvider.getAverageScore(courseId);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hasil $courseTitle',
          style: GoogleFonts.roboto(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(2),
          child: Divider(height: 2, thickness: 1, color: AppColors.lightGrey),
        ),
      ),
      body: results.isEmpty
          ? const EmptyStateWidget(
              icon: '📊',
              title: 'Belum Ada Hasil',
              description: 'Selesaikan kuis course untuk melihat hasil Anda!',
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text(
                                'Best Score',
                                style: GoogleFonts.roboto(
                                  fontSize: 12,
                                  color: AppColors.softGrey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${bestScore ?? 0}',
                                style: GoogleFonts.roboto(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'Attempts',
                                style: GoogleFonts.roboto(
                                  fontSize: 12,
                                  color: AppColors.softGrey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${results.length}',
                                style: GoogleFonts.roboto(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'Avg Score',
                                style: GoogleFonts.roboto(
                                  fontSize: 12,
                                  color: AppColors.softGrey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${avgScore?.toStringAsFixed(1) ?? 0}',
                                style: GoogleFonts.roboto(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final result = results[index];
                        return _buildResultCard(result);
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildResultCard(CourseResult result) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: result.isPassed
              ? AppColors.success.withOpacity(0.3)
              : AppColors.warning.withOpacity(0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: result.isPassed
                  ? AppColors.success.withOpacity(0.1)
                  : AppColors.warning.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${result.score}',
                style: GoogleFonts.roboto(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color:
                      result.isPassed ? AppColors.success : AppColors.warning,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Attempt #${result.attemptNumber}',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: result.isPassed
                            ? AppColors.success.withOpacity(0.1)
                            : AppColors.warning.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        result.isPassed ? 'Lulus' : 'Belum Lulus',
                        style: GoogleFonts.roboto(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: result.isPassed
                              ? AppColors.success
                              : AppColors.warning,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${result.correctAnswers}/${result.totalQuestions} Benar • ${result.timeTakenSeconds ~/ 60} Menit',
                  style: GoogleFonts.roboto(
                    fontSize: 12,
                    color: AppColors.softGrey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  result.completedAt.toString().split('.')[0],
                  style: GoogleFonts.roboto(
                    fontSize: 11,
                    color: AppColors.lightGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
