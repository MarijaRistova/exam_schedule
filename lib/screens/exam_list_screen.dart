import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../data/exam_data.dart';
import '../widgets/exam_card.dart';
import 'exam_details_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Exam> sortedExams = List<Exam>.from(exams);

    sortedExams.sort(
          (a, b) => a.dateTime.compareTo(b.dateTime),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 233114',
          style: TextStyle(fontSize: 18),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];

                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExamDetailsScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Badge(
                backgroundColor: Colors.indigo,
                largeSize: 36,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                label: Text(
                  'Вкупно испити: ${sortedExams.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}