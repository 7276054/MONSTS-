import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/meal.dart';

class DietPlanPage extends StatefulWidget {
  final String selectedDietType;
  final ValueChanged<String> onDietTypeChanged;

  DietPlanPage({
    required this.selectedDietType,
    required this.onDietTypeChanged,
  });

  @override
  _DietPlanPageState createState() => _DietPlanPageState();
}

class _DietPlanPageState extends State<DietPlanPage> {
  final List<String> dietTypes = ['Weight Loss', 'Maintenance', 'Muscle Gain'];

  late List<Meal> currentMeals;

  @override
  void initState() {
    super.initState();
    currentMeals = dietPlans[widget.selectedDietType] ?? [];
  }

  @override
  void didUpdateWidget(covariant DietPlanPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedDietType != oldWidget.selectedDietType) {
      setState(() {
        currentMeals = dietPlans[widget.selectedDietType] ?? [];
      });
    }
  }

  int get totalCalories =>
      currentMeals.fold(0, (prev, meal) => prev + meal.calories);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DropdownButtonFormField<String>(
            value: widget.selectedDietType,
            dropdownColor: const Color(0xFF2E2E4D),
            style: const TextStyle(color: Colors.white, fontSize: 18),
            decoration: InputDecoration(
              labelText: 'Select Your Goal',
              labelStyle: const TextStyle(color: Colors.purpleAccent),
              filled: true,
              fillColor: const Color(0xFF222240),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
            items: dietTypes.map((type) {
              return DropdownMenuItem(value: type, child: Text(type));
            }).toList(),
            onChanged: (value) {
              if (value != null) widget.onDietTypeChanged(value);
            },
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: currentMeals.isEmpty
              ? Center(
                  child: Text(
                    'No meal plan available',
                    style: TextStyle(color: Colors.grey[400], fontSize: 18),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: currentMeals.length + 1,
                  itemBuilder: (ctx, index) {
                    if (index == currentMeals.length) {
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        color: Colors.deepPurpleAccent,
                        child: ListTile(
                          leading: const Icon(
                            Icons.local_fire_department,
                            size: 36,
                            color: Colors.white,
                          ),
                          title: const Text(
                            'Total Calories',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          trailing: Text(
                            '$totalCalories kcal',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                        ),
                      );
                    }
                    final meal = currentMeals[index];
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
                        leading: CircleAvatar(
                          backgroundColor: Colors.purpleAccent,
                          child: Text(
                            meal.name.substring(0, 1),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          meal.name,
                          style: const TextStyle(
                            color: Colors.purpleAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        subtitle: Text(
                          meal.description,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        trailing: Text(
                          '${meal.calories} kcal',
                          style: const TextStyle(
                            color: Colors.amberAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
