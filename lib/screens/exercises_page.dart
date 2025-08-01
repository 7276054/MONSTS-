import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import 'exercise_detail_screen.dart';
import '../models/exercise.dart';

class ExercisesPage extends StatefulWidget {
  @override
  _ExercisesPageState createState() => _ExercisesPageState();
}

class _ExercisesPageState extends State<ExercisesPage> {
  String searchTerm = '';

  List<Exercise> get filteredExercises {
    if (searchTerm.trim().isEmpty) return allExercises;
    return allExercises.where((ex) {
      final lower = searchTerm.toLowerCase();
      return ex.name.toLowerCase().contains(lower) ||
          ex.muscleGroups.any((grp) => grp.toLowerCase().contains(lower));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search exercises or muscle groups...',
              hintStyle: TextStyle(color: Colors.grey[400]),
              prefixIcon: const Icon(Icons.search, color: Colors.purpleAccent),
              filled: true,
              fillColor: const Color(0xFF2E2E4D),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (val) => setState(() => searchTerm = val),
          ),
        ),
        Expanded(
          child: filteredExercises.isEmpty
              ? Center(
                  child: Text(
                    'No exercises found',
                    style: TextStyle(color: Colors.grey[400], fontSize: 18),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: filteredExercises.length,
                  itemBuilder: (_, index) {
                    final ex = filteredExercises[index];
                    return Card(
                      color: const Color(0xFF2F2F51),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        leading: Text(
                          ex.asset,
                          style: const TextStyle(fontSize: 36),
                        ),
                        title: Text(
                          ex.name,
                          style: const TextStyle(
                            color: Colors.purpleAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        subtitle: Text(
                          ex.muscleGroups.join(', '),
                          style: const TextStyle(color: Colors.white70),
                        ),
                        trailing: const Icon(
                          Icons.info_outline,
                          color: Colors.purpleAccent,
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ExerciseDetailScreen(exercise: ex),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
