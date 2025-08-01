import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../models/exercise.dart';
import '../data/sample_data.dart';
import 'exercise_animation_screen.dart';

class SchedulePage extends StatefulWidget {
  final Map<DateTime, List<Exercise>> scheduledExercises;
  final Function(Map<DateTime, List<Exercise>>) onScheduleChanged;

  SchedulePage({
    required this.scheduledExercises,
    required this.onScheduleChanged,
  });

  @override
  _SchedulePageState createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;

  List<Exercise> get _selectedExercises =>
      widget.scheduledExercises[_selectedDay] ?? [];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _focusedDay = now;
    _selectedDay = DateTime(now.year, now.month, now.day);
  }

  void _toggleExerciseForDay(Exercise exercise) {
    final scheduleCopy = Map<DateTime, List<Exercise>>.from(
      widget.scheduledExercises,
    );
    List<Exercise> dayList = scheduleCopy[_selectedDay] ?? [];
    if (dayList.contains(exercise)) {
      dayList = List.of(dayList)..remove(exercise);
    } else {
      dayList = List.of(dayList)..add(exercise);
    }
    scheduleCopy[_selectedDay] = dayList;
    widget.onScheduleChanged(scheduleCopy);
    setState(() {});
  }

  void _showAddExerciseDialog() async {
    final exercisesNotOnDay = allExercises
        .where((ex) => !_selectedExercises.contains(ex))
        .toList();

    if (exercisesNotOnDay.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("All exercises already scheduled for this day."),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    Exercise? selectedExercise;

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Color(0xFF2F2F51),
        title: Text(
          'Add Exercise to ${_selectedDay.toLocal().toString().split(' ')[0]}',
          style: TextStyle(
            color: Colors.purpleAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Container(
          width: double.minPositive,
          height: 300,
          child: ListView.builder(
            itemCount: exercisesNotOnDay.length,
            itemBuilder: (ctx, index) {
              final exercise = exercisesNotOnDay[index];
              return ListTile(
                leading: Text(exercise.asset, style: TextStyle(fontSize: 28)),
                title: Text(
                  exercise.name,
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  exercise.muscleGroups.join(', '),
                  style: TextStyle(color: Colors.white70),
                ),
                onTap: () {
                  selectedExercise = exercise;
                  Navigator.of(ctx).pop();
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            child: Text('Cancel', style: TextStyle(color: Colors.purpleAccent)),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
        ],
      ),
    );

    if (selectedExercise != null) {
      _toggleExerciseForDay(selectedExercise!);
    }
  }

  void _showExerciseAnimation(Exercise exercise) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ExerciseAnimationScreen(exercise: exercise),
        fullscreenDialog: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TableCalendar<Exercise>(
          locale: 'en_US',
          firstDay: DateTime.utc(2020, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: _focusedDay,
          calendarFormat: CalendarFormat.week,
          selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
          eventLoader: (day) => widget.scheduledExercises[day] ?? [],
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = DateTime(
                selectedDay.year,
                selectedDay.month,
                selectedDay.day,
              );
              _focusedDay = focusedDay;
            });
          },
          calendarStyle: CalendarStyle(
            todayDecoration: BoxDecoration(
              color: Colors.purpleAccent,
              shape: BoxShape.circle,
            ),
            selectedDecoration: BoxDecoration(
              color: Colors.deepPurpleAccent,
              shape: BoxShape.circle,
            ),
            markerDecoration: BoxDecoration(
              color: Colors.amberAccent,
              shape: BoxShape.circle,
            ),
          ),
          headerStyle: HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
            titleTextStyle: TextStyle(
              color: Colors.purpleAccent,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            leftChevronIcon: Icon(
              Icons.chevron_left,
              color: Colors.purpleAccent,
            ),
            rightChevronIcon: Icon(
              Icons.chevron_right,
              color: Colors.purpleAccent,
            ),
          ),
        ),
        SizedBox(height: 8),
        Expanded(
          child: _selectedExercises.isEmpty
              ? Center(
                  child: Text(
                    'No exercises scheduled for this day.\nTap + to add exercises.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: Colors.grey[400]),
                  ),
                )
              : ListView.builder(
                  itemCount: _selectedExercises.length,
                  itemBuilder: (_, index) {
                    final exercise = _selectedExercises[index];
                    return Card(
                      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      color: Color(0xFF2F2F51),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        title: Text(
                          exercise.name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.purpleAccent,
                          ),
                        ),
                        subtitle: Text(
                          exercise.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white70),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.play_circle_fill,
                                color: Colors.amberAccent,
                              ),
                              tooltip: 'Play Animation',
                              onPressed: () => _showExerciseAnimation(exercise),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.remove_circle_outline,
                                color: Colors.redAccent,
                              ),
                              tooltip: 'Remove from schedule',
                              onPressed: () => _toggleExerciseForDay(exercise),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: FloatingActionButton.extended(
            icon: Icon(Icons.add),
            label: Text('Add Exercise'),
            backgroundColor: Colors.purpleAccent,
            onPressed: _showAddExerciseDialog,
            elevation: 6,
          ),
        ),
      ],
    );
  }
}
