enum SkinType {
  normal,
  dry,
  oily,
  combination,
  sensitive,
}

class SkinAnalysis {
  final SkinType skinType;
  final List<String> concerns;
  final int age;
  final String climateType;
  final bool hasAllergies;
  final List<String> currentProducts;

  SkinAnalysis({
    required this.skinType,
    required this.concerns,
    required this.age,
    required this.climateType,
    required this.hasAllergies,
    required this.currentProducts,
  });

  String getSkinTypeDescription() {
    switch (skinType) {
      case SkinType.normal:
        return 'Normal skin is well-balanced, not too dry or oily.';
      case SkinType.dry:
        return 'Dry skin lacks moisture and may feel tight or flaky.';
      case SkinType.oily:
        return 'Oily skin produces excess sebum and may appear shiny.';
      case SkinType.combination:
        return 'Combination skin has both oily and dry areas.';
      case SkinType.sensitive:
        return 'Sensitive skin is prone to irritation and redness.';
    }
  }
}
