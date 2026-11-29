import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/education.dart';

class EducationDetailScreen extends StatelessWidget {
  final Education education;

  const EducationDetailScreen({super.key, required this.education});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(education.institution)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              education.institution,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Text('Degree',
                style: Theme.of(context).textTheme.titleMedium),
            Text(education.degree),
            const SizedBox(height: 16),
            Text('Description',
                style: Theme.of(context).textTheme.titleMedium),
            Text(education.description),
            const SizedBox(height: 16),
            Text('Started at',
                style: Theme.of(context).textTheme.titleMedium),
            Text(education.startedAt),
            const SizedBox(height: 16),
            Text('Ended at',
                style: Theme.of(context).textTheme.titleMedium),
            Text(education.endedAt ?? '-'),
          ],
        ),
      ),
    );
  }
}