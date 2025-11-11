import 'package:flutter/material.dart';
import '../models/exam.dart';
import 'package:intl/intl.dart';
import '../screens/exam_screen.dart';


class ExamCard extends StatelessWidget {
  final Exam exam;
  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);
    final color = isPast ? Colors.grey[300] : Colors.blue[100];

    return Card(
      color: color,
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(exam.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Icon(Icons.calendar_today, size: 16),
              const SizedBox(width: 4),
              Text(DateFormat('dd.MM.yyyy – HH:mm').format(exam.dateTime)),
            ]),
            Row(children: [
              const Icon(Icons.room, size: 16),
              const SizedBox(width: 4),
              Text(exam.rooms.join(', ')),
            ]),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ExamScreen(exam: exam)),
          );
        },
      ),
    );
  }
}
