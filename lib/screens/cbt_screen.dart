import 'package:flutter/material.dart';

class CBTScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CBT Techniques'),
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          ListTile(
            title: Text('Thought Records'),
            subtitle: Text('Identify and challenge negative thoughts.'),
            onTap: () {
              // Navigate to Thought Records screen or show details
            },
          ),
          ListTile(
            title: Text('Behavioral Experiments'),
            subtitle: Text('Test and change unhelpful behaviors.'),
            onTap: () {
              // Navigate to Behavioral Experiments screen or show details
            },
          ),
          ListTile(
            title: Text('Exposure Therapy'),
            subtitle: Text('Gradually face fears to reduce anxiety.'),
            onTap: () {
              // Navigate to Exposure Therapy screen or show details
            },
          ),
          ListTile(
            title: Text('Activity Scheduling'),
            subtitle: Text('Plan and engage in positive activities.'),
            onTap: () {
              // Navigate to Activity Scheduling screen or show details
            },
          ),
          ListTile(
            title: Text('Relaxation Techniques'),
            subtitle: Text('Learn methods to reduce stress and anxiety.'),
            onTap: () {
              // Navigate to Relaxation Techniques screen or show details
            },
          ),
        ],
      ),
    );
  }
}
