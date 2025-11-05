class SkincareProduct {
  final String name;
  final String category;
  final String description;
  final String usage;
  final List<String> benefits;

  SkincareProduct({
    required this.name,
    required this.category,
    required this.description,
    required this.usage,
    required this.benefits,
  });
}

class SkincareRoutine {
  final List<SkincareProduct> morningRoutine;
  final List<SkincareProduct> eveningRoutine;
  final List<String> tips;

  SkincareRoutine({
    required this.morningRoutine,
    required this.eveningRoutine,
    required this.tips,
  });
}
