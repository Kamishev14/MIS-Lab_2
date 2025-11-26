class MealSummary {
  final String id;
  final String name;
  final String thumb;

  MealSummary({
    required this.id,
    required this.name,
    required this.thumb,
  });

  factory MealSummary.fromJson(Map<String, dynamic> json) {
    return MealSummary(
      id: json["idMeal"],
      name: json["strMeal"],
      thumb: json["strMealThumb"],
    );
  }
}

class MealDetail {
  final String id;
  final String name;
  final String instructions;
  final String thumb;
  final String youtube;
  final List<Map<String, String>> ingredients;

  MealDetail({
    required this.id,
    required this.name,
    required this.instructions,
    required this.thumb,
    required this.youtube,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    List<Map<String, String>> ings = [];

    for (int i = 1; i <= 20; i++) {
      final ing = json["strIngredient$i"];
      final meas = json["strMeasure$i"];
      if (ing != null && ing.toString().trim().isNotEmpty) {
        ings.add({"ingredient": ing, "measure": meas ?? ""});
      }
    }

    return MealDetail(
      id: json["idMeal"],
      name: json["strMeal"],
      instructions: json["strInstructions"] ?? "",
      thumb: json["strMealThumb"] ?? "",
      youtube: json["strYoutube"] ?? "",
      ingredients: ings,
    );
  }
}
