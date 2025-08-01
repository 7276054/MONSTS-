import '../models/exercise.dart';
import '../models/meal.dart';

// All exercises data
final List<Exercise> allExercises = [
  Exercise(
    name: 'Jumping Jacks',
    asset: '🤸‍♂️',
    description:
        'A physical jumping exercise performed by jumping to a position with the legs spread wide and the hands going overhead.',
    durationSeconds: 15,
    muscleGroups: ['Full Body', 'Cardio'],
  ),
  Exercise(
    name: 'Push Ups',
    asset: '🤜',
    description:
        'An upper body strength exercise that involves raising and lowering the body using the arms.',
    durationSeconds: 20,
    muscleGroups: ['Chest', 'Arms', 'Core'],
  ),
  Exercise(
    name: 'Squats',
    asset: '🦵',
    description: 'A lower body exercise to strengthen the legs and glutes.',
    durationSeconds: 25,
    muscleGroups: ['Legs', 'Glutes'],
  ),
  Exercise(
    name: 'Plank',
    asset: '🧍‍♂️',
    description: 'Core strengthening exercise holding a static position.',
    durationSeconds: 30,
    muscleGroups: ['Core', 'Back'],
  ),
  Exercise(
    name: 'Mountain Climbers',
    asset: '⛰️',
    description:
        'Cardio exercise simulating climbing a mountain quickly on the floor.',
    durationSeconds: 20,
    muscleGroups: ['Full Body', 'Cardio'],
  ),
  Exercise(
    name: 'Lunges',
    asset: '🚶‍♂️',
    description: 'Leg exercise focusing on glutes and thighs.',
    durationSeconds: 25,
    muscleGroups: ['Legs', 'Glutes'],
  ),
];

// Diet plans mapped by goal
final Map<String, List<Meal>> dietPlans = {
  'Weight Loss': [
    Meal(
      name: 'Breakfast',
      description: 'Graunt oatmeal with fruits',
      calories: 300,
    ),
    Meal(name: 'Snack', description: 'Greek Yogurt', calories: 100),
    Meal(
      name: 'Lunch',
      description: 'Grilled chicken and veggies',
      calories: 450,
    ),
    Meal(name: 'Snack', description: 'Almonds handful', calories: 150),
    Meal(
      name: 'Dinner',
      description: 'Baked salmon and steamed broccoli',
      calories: 400,
    ),
  ],
  'Muscle Gain': [
    Meal(
      name: 'Breakfast',
      description: '3 scrambled eggs and whole wheat toast',
      calories: 550,
    ),
    Meal(name: 'Snack', description: 'Protein shake', calories: 250),
    Meal(
      name: 'Lunch',
      description: 'Brown rice and chicken breast',
      calories: 650,
    ),
    Meal(name: 'Snack', description: 'Peanut butter sandwich', calories: 300),
    Meal(
      name: 'Dinner',
      description: 'Grilled steak with sweet potatoes',
      calories: 700,
    ),
  ],
  'Maintenance': [
    Meal(
      name: 'Breakfast',
      description: 'Smoothie with banana, spinach and protein powder',
      calories: 450,
    ),
    Meal(name: 'Snack', description: 'Mixed nuts', calories: 200),
    Meal(
      name: 'Lunch',
      description: 'Turkey sandwich with salad',
      calories: 550,
    ),
    Meal(
      name: 'Snack',
      description: 'Carrot sticks with hummus',
      calories: 150,
    ),
    Meal(
      name: 'Dinner',
      description: 'Grilled chicken with quinoa and veggies',
      calories: 550,
    ),
  ],
};
