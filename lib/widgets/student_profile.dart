import 'package:flutter/material.dart';

import '../data/student_data.dart';
import '../theme/app_style.dart';

// Adapted from Midterm Lab 2: display-only, shared fictional student data.
class StudentProfile extends StatelessWidget {
  const StudentProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppStyle.panel(color: AppStyle.paleGreen),
          child: const Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: AppStyle.avatarGreen,
                child: Icon(Icons.person, size: 44, color: AppStyle.green),
              ),
              SizedBox(height: 12),
              Text(StudentData.name,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppStyle.ink, fontSize: 22,
                      fontWeight: FontWeight.w700)),
              SizedBox(height: 4),
              Text(StudentData.course, textAlign: TextAlign.center,
                  style: TextStyle(color: AppStyle.muted)),
              SizedBox(height: 8),
              Text('Sample student profile', textAlign: TextAlign.center,
                  style: TextStyle(color: AppStyle.green, fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(height: AppStyle.sectionSpacing),
        const Text('Student Information', style: AppStyle.sectionTitle),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
          decoration: AppStyle.panel(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _field('Name', StudentData.name),
              const Divider(height: 1, color: AppStyle.line),
              _field('Age', StudentData.age),
              const Divider(height: 1, color: AppStyle.line),
              _field('Course/Year/Section', StudentData.course),
              const Divider(height: 1, color: AppStyle.line),
              _field('About me', StudentData.about),
              const Divider(height: 1, color: AppStyle.line),
              _field('Achievements', StudentData.achievements),
              const Divider(height: 1, color: AppStyle.line),
              _field('Skills', StudentData.skills),
            ],
          ),
        ),
      ],
    );
  }

  Widget _field(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppStyle.green,
              fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 5),
          Text(value, style: AppStyle.body),
        ],
      ),
    );
  }
}
