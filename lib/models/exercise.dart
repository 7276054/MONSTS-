class Exercise {
  final String name;
  final String asset; // emoji or icon symbol
  final String description;
  final int durationSeconds;
  final List<String> muscleGroups;

  Exercise({
    required this.name,
    required this.asset,
    required this.description,
    required this.durationSeconds,
    required this.muscleGroups,
  });
}
