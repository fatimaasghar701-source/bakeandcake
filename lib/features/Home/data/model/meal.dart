class Meal {
  final String idMeal;
  final String strMeal;
  final String strMealThumb;

  Meal({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
  });

  factory Meal.fromJson(dynamic json) {
    return Meal(
      idMeal: json['idMeal'] ?? "",
      strMeal: json['strMeal'] ?? "",
      strMealThumb: json['strMealThumb'] ?? "",
    );
  }

  Meal copyWith({
    String? idMeal,
    String? strMeal,
    String? strMealThumb,
  }) =>
      Meal(
        idMeal: idMeal ?? this.idMeal,
        strMeal: strMeal ?? this.strMeal,
        strMealThumb: strMealThumb ?? this.strMealThumb,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['idMeal'] = idMeal;
    map['strMeal'] = strMeal;
    map['strMealThumb'] = strMealThumb;
    return map;
  }
}
