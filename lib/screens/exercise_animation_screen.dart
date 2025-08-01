import 'package:flutter/material.dart';

import '../models/exercise.dart';

class ExerciseAnimationScreen extends StatefulWidget {
  final Exercise exercise;

  const ExerciseAnimationScreen({required this.exercise});

  @override
  _ExerciseAnimationScreenState createState() =>
      _ExerciseAnimationScreenState();
}

class _ExerciseAnimationScreenState extends State<ExerciseAnimationScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _bounceAnimation;

  late int _secondsRemaining;
  late AnimationController _countdownController;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = widget.exercise.durationSeconds;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _bounceAnimation =
        Tween<double>(begin: 1.0, end: 1.4).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        )..addStatusListener((status) {
          if (status == AnimationStatus.completed) {
            _controller.reverse();
          } else if (status == AnimationStatus.dismissed) {
            _controller.forward();
          }
        });
    _controller.forward();

    _countdownController =
        AnimationController(
            vsync: this,
            duration: Duration(seconds: _secondsRemaining),
          )
          ..forward()
          ..addListener(() {
            final secondsLeft =
                _secondsRemaining -
                (_countdownController.value * _secondsRemaining);
            if (secondsLeft.ceil() != _secondsRemaining) {
              setState(() {
                _secondsRemaining = secondsLeft.ceil();
              });
            }
          })
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              _controller.stop();
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(
                    'Well Done!',
                    style: TextStyle(color: Colors.purpleAccent),
                  ),
                  content: Text('${widget.exercise.name} completed!'),
                  backgroundColor: const Color(0xFF2E2E4D),
                  actions: [
                    TextButton(
                      child: Text(
                        'Close',
                        style: TextStyle(color: Colors.purpleAccent),
                      ),
                      onPressed: () {
                        Navigator.pop(context); // dialog
                        Navigator.pop(context); // screen
                      },
                    ),
                  ],
                ),
              );
            }
          });
  }

  @override
  void dispose() {
    _controller.dispose();
    _countdownController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final exercise = widget.exercise;
    return Scaffold(
      backgroundColor: const Color(0xFF12122B),
      appBar: AppBar(
        title: Text(exercise.name),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _bounceAnimation,
              child: Text(
                exercise.asset,
                style: const TextStyle(fontSize: 110),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'Duration: ${exercise.durationSeconds}s',
              style: const TextStyle(fontSize: 22, color: Colors.white70),
            ),
            const SizedBox(height: 10),
            Text(
              'Remaining: $_secondsRemaining s',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: _secondsRemaining <= 3
                    ? Colors.redAccent
                    : Colors.purpleAccent,
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                exercise.description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
