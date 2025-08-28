import 'package:flutter/material.dart';


class BreathingWidget extends StatelessWidget {
  final List<Map<String, String>> exercises = [
    {
      'title': '4-7-8 Breathing',
      'description': 'Inhale for 4 seconds, hold for 7 seconds, exhale for 8 seconds.',
    },
    {
      'title': 'Box Breathing',
      'description': 'Inhale for 4 seconds, hold for 4 seconds, exhale for 4 seconds, hold for 4 seconds.',
    },
    {
      'title': 'Pursed-Lip Breathing',
      'description': 'Inhale deeply through your nose, exhale slowly through pursed lips.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Breathing Exercises'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8.0),
            child: ListTile(
              title: Text(exercises[index]['title']!, style: TextStyle(fontSize: 18)),
              subtitle: Text(exercises[index]['description']!),
            ),
          );
        },
      ),
    );
  }
}
