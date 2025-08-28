import 'package:flutter/material.dart';

class ProfessionalResourcesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Professional Resources'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Find a Therapist:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              '1. Dr. Alice Johnson\nEmail: alice.johnson@example.com\n\n'
'2. Dr. Rajesh Mehra\nEmail: rajesh.mehra@example.com\n\n'
'3. Dr. Charlie Brown\nEmail: charlie.brown@example.com\n\n'
'4. Dr. Priya Sharma\nEmail: priya.sharma@example.com',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

