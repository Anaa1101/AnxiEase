import 'package:flutter/material.dart';

class MeditationScreen extends StatelessWidget {
  final List<String> durations = ['5 minutes', '10 minutes', '15 minutes'];

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = Theme.of(context).colorScheme.background;
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final Color textColor = Theme.of(context).colorScheme.onBackground;

    String selectedDuration = durations[0]; // Default value

    return Scaffold(
      appBar: AppBar(
        title: Text('Meditation', style: Theme.of(context).textTheme.titleLarge),
        backgroundColor: primaryColor,
      ),
      backgroundColor: backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: StatefulBuilder(
          builder: (context, setState) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Icon(Icons.self_improvement, size: 80, color: primaryColor),
              ),
              SizedBox(height: 20),
              Text(
                'Welcome to your daily moment of calm.',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: textColor),
              ),
              SizedBox(height: 10),
              Text(
                'Meditation helps reduce stress, increase focus, and improve well-being. Choose your session duration below.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: textColor),
              ),
              SizedBox(height: 20),
              DropdownButton<String>(
                value: selectedDuration,
                items: durations.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: Theme.of(context).textTheme.bodyMedium),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    selectedDuration = newValue!;
                  });
                },
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(16.0),
                color: primaryColor,
                child: Text(
                  'Relax and follow the guided meditation.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Action for the button
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Starting your $selectedDuration session...')),
                  );
                },
                child: Text(
                  'Start Meditation',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
