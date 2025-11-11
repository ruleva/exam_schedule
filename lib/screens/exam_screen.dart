import 'package:flutter/material.dart';
import '../models/exam.dart';
import 'package:intl/intl.dart';

class ExamScreen extends StatelessWidget {
  final Exam exam;
  const ExamScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);
    final days = diff.inDays;
    final hours = diff.inHours % 24;

    return Scaffold(
      appBar: AppBar(title: Text(exam.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Дата и време: ${DateFormat('dd.MM.yyyy – HH:mm').format(exam.dateTime)}'),
            const SizedBox(height: 8),
            Text('Простории: ${exam.rooms.join(', ')}'),
            const SizedBox(height: 16),
            Text('Преостанато време: $days дена, $hours часа'),
          ],
        ),
      ),
    );
  }
}
