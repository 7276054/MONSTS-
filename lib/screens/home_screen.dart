import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/exercise.dart';
import 'diet_plan_page.dart';
import 'exercises_page.dart';
import 'schedule_page.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  /// scheduled exercises by day (only date part matters)
  Map<DateTime, List<Exercise>> scheduledExercises = {};

  String selectedDietType = 'Maintenance';

  @override
  void initState() {
    super.initState();
    _initSampleSchedule();
  }

  void _initSampleSchedule() {
    final now = DateTime.now();
    // Initialize schedule with random exercises in a week window
    for (int i = -3; i <= 3; i++) {
      final day = DateTime(now.year, now.month, now.day + i);
      scheduledExercises[day] = _generateRandomDayExercises();
    }
  }

  List<Exercise> _generateRandomDayExercises() {
    final List<Exercise> dayExercises = [];
    final random = DateTime.now().millisecondsSinceEpoch;
    final count = 1 + (random % 3); // 1 to 3 exercises
    for (int i = 0; i < count; i++) {
      dayExercises.add(allExercises[random % allExercises.length]);
    }
    return dayExercises;
  }

  void _onTabTapped(int index) {
    setState(() {
      _tabIndex = index;
    });
  }

  void _updateSchedule(Map<DateTime, List<Exercise>> newSchedule) {
    setState(() {
      scheduledExercises = newSchedule;
    });
  }

  void _changeDietType(String newType) {
    setState(() {
      selectedDietType = newType;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget currentScreen;
    String appBarTitle;

    switch (_tabIndex) {
      case 0:
        appBarTitle = 'Schedule';
        currentScreen = SchedulePage(
          scheduledExercises: scheduledExercises,
          onScheduleChanged: _updateSchedule,
        );
        break;
      case 1:
        appBarTitle = 'Exercises';
        currentScreen = ExercisesPage();
        break;
      case 2:
        appBarTitle = 'Diet Plan';
        currentScreen = DietPlanPage(
          selectedDietType: selectedDietType,
          onDietTypeChanged: _changeDietType,
        );
        break;
      default:
        appBarTitle = 'Gym Scheduler';
        currentScreen = Center(child: Text('Unknown tab'));
    }

    return Scaffold(
      appBar: AppBar(title: Text(appBarTitle), centerTitle: true, elevation: 4),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabIndex,
        onTap: _onTabTapped,
        backgroundColor: Color(0xFF2E2E4D),
        selectedItemColor: Colors.purpleAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Exercises',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Diet',
          ),
        ],
      ),
      body: currentScreen,
    );
  }
}
