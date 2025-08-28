import 'package:flutter/material.dart';

class MuscleRelaxationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Progressive Muscle Relaxation'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              'What is Progressive Muscle Relaxation?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Progressive Muscle Relaxation (PMR) is a technique for reducing stress and anxiety by tensing and then relaxing different muscle groups in the body. This method helps to increase awareness of physical sensations and promotes relaxation.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              'Steps to Perform Progressive Muscle Relaxation:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              '1. **Find a Quiet Place**: Sit or lie down in a comfortable position in a quiet place where you won\'t be disturbed.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '2. **Close Your Eyes**: Close your eyes and take a few deep breaths to calm yourself.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '3. **Start with Your Feet**: Tense the muscles in your feet as tightly as you can. Hold the tension for 5-10 seconds, then release and relax for 20-30 seconds.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '4. **Move Up the Body**: Gradually move up through your body, tensing and relaxing each muscle group. For example, tensing your calves, thighs, abdomen, hands, arms, shoulders, neck, and face.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '5. **Focus on the Difference**: Pay attention to the contrast between the tension and relaxation in each muscle group. This helps to become more aware of physical sensations and enhances relaxation.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '6. **Repeat if Necessary**: You can repeat the process with any muscle group that still feels tense.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              'Tips for Effective Relaxation:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              '1. **Practice Regularly**: The more you practice PMR, the more effective it becomes. Try to incorporate it into your daily routine.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '2. **Stay Consistent**: Perform PMR at the same time each day to build a habit and improve its effectiveness.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '3. **Be Patient**: It may take some time to master the technique and experience its full benefits. Be patient with yourself.',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '4. **Combine with Breathing Exercises**: Combining PMR with deep breathing exercises can enhance the relaxation effect.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              'When practiced regularly, Progressive Muscle Relaxation can help you manage stress and anxiety, improve sleep quality, and increase overall well-being.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
