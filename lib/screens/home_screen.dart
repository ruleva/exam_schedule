import 'package:flutter/material.dart';
import '../data/exams_data.dart';
import '../widgets/exam_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime)); 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 221177'), 
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamCard(exam: exams[index]);
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('Вкупно испити: ${exams.length}', textAlign: TextAlign.center),
      ),
    );
  }
}
