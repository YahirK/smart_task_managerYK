import 'package:flutter/material.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';

class TaskDetailsPage extends StatelessWidget {
  const TaskDetailsPage({required this.task, super.key});

  final Task task;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(task.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Description:', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(task.description),
            const SizedBox(height: 16),
            Text('Status:', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(task.completed ? 'Completed' : 'Pending'),
          ],
        ),
      ),
    );
  }
}