import 'package:flutter/material.dart';
import 'breathing_exercise_screen.dart';  
import 'journal_screen.dart';
import 'meditation_screen.dart';
import 'muscle_relaxation_screen.dart';
import 'cbt_screen.dart';
import 'community_screen.dart';
import 'professional_resources_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> tools = [
    {
      'title': 'Breathing Exercises',
      'image': 'assets/images/breathing_exercises.jpeg',
      'screen': BreathingExerciseScreen(),
      'color': Colors.blueAccent,
    },
    {
      'title': 'Mood Journal',
      'image': 'assets/images/mood_journal.jpeg',
      'screen': JournalScreen(),
      'color': Colors.purpleAccent,
    },
    {
      'title': 'Meditation',
      'image': 'assets/images/meditation.jpeg',
      'screen': MeditationScreen(),
      'color': Colors.greenAccent,
    },
    {
      'title': 'Progressive Muscle Relaxation',
      'image': 'assets/images/muscle_relaxation.jpeg',
      'screen': MuscleRelaxationScreen(),
      'color': Colors.orangeAccent,
    },
    {
      'title': 'CBT Techniques',
      'image': 'assets/images/cbt.jpeg',
      'screen': CBTScreen(),
      'color': Colors.tealAccent,
    },
    {
      'title': 'Community Support',
      'image': 'assets/images/community_support.jpeg',
      'screen': CommunityScreen(),
      'color': Colors.pinkAccent,
    },
    {
      'title': 'Professional Resources',
      'image': 'assets/images/professional_resources.jpeg',
      'screen': ProfessionalResourcesScreen(),
      'color': Colors.deepOrangeAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: Text('AnxiEase', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Explore Wellness Tools',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.teal.shade900,
            ),
          ),
          SizedBox(height: 16),
          ...tools.map((tool) {
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => tool['screen']),
              ),
              child: Container(
                margin: EdgeInsets.only(bottom: 16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [tool['color'].withOpacity(0.7), tool['color']],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: tool['color'].withOpacity(0.4),
                      blurRadius: 10,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        tool['image'],
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        tool['title'],
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, color: Colors.white),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
