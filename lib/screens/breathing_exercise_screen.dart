import 'dart:async';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class BreathingExerciseScreen extends StatefulWidget {
  @override
  _BreathingExerciseScreenState createState() => _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;
  late Animation<Color?> _colorAnimation;
  late VideoPlayerController _videoController;

  bool _isBreathing = false;
  int _seconds = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _videoController = VideoPlayerController.asset('assets/images/leafy_animation.mp4')
      ..setLooping(true)
      ..initialize().then((_) {
        setState(() {});
        _videoController.play();
      });

    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    _sizeAnimation = Tween<double>(begin: 100.0, end: 200.0).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _colorAnimation = ColorTween(begin: Colors.yellow.shade300, end: Colors.yellow.shade700).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  void _startBreathingExercise() {
    setState(() {
      _isBreathing = true;
      _seconds = 30;
    });
    _controller.repeat(reverse: true);
    _startCountdown();
  }

  void _stopBreathingExercise() {
    setState(() {
      _isBreathing = false;
    });
    _controller.stop();
    _timer?.cancel();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() {
          _seconds--;
        });
      } else {
        _stopBreathingExercise();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🎥 Background Video
          if (_videoController.value.isInitialized)
            Positioned.fill(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _videoController.value.size.width,
                  height: _videoController.value.size.height,
                  child: VideoPlayer(_videoController),
                ),
              ),
            ),

          // 🔙 Back Button - Top Left
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.black, size: 28),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ),

          // 🌬️ Breathing Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isBreathing)
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Column(
                        children: [
                          Container(
                            width: _sizeAnimation.value,
                            height: _sizeAnimation.value,
                            decoration: BoxDecoration(
                              color: _colorAnimation.value?.withOpacity(0.8),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                _sizeAnimation.value > 150 ? 'Inhale' : 'Exhale',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 30),
                          Text(
                            'Breathing ${_sizeAnimation.value > 150 ? 'In' : 'Out'}',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
                          ),
                          SizedBox(height: 30),
                          Text(
                            'Time Left: ${_seconds}s',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
                          ),
                        ],
                      );
                    },
                  )
                else
                  Text(
                    'Press Start to Begin Breathing Exercise',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _isBreathing ? _stopBreathingExercise : _startBreathingExercise,
                  child: Text(_isBreathing ? 'Stop' : 'Start'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isBreathing ? Colors.red : Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    textStyle: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
