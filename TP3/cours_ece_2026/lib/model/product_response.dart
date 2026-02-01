import 'product.dart';

class ProductResponse {
  final ProductItem? response;
  final String? error;

  ProductResponse({this.response, this.error});

  ProductResponse.fromJson(Map<String, dynamic> json)
    : response = json['response'] != null
          ? ProductItem.fromJson(json['response'])
          : null,
      error = json['error'];
}

class ProductItem {
  final String? name;
  final String? altName;
  final String? barcode;
  final ProductPictures? pictures;
  final String? quantity;
  final List<String>? brands;
  final List<String>? stores;
  final List<String>? countries;
  final List<String>? manufacturingCountries;
  final String? nutriScore;
  final int? novaScore;
  final int? ecoScore;
  final String? ecoScoreGrade;
  final double? nutritionScore;
  final ProductIngredients? ingredients;
  final ProductNutrientLevels? nutrientLevels;
  final ProductNutritionFacts? nutritionFacts;
  final Map<String, String>? additives;
  final ProductAllergens? allergens;
  final ProductTraces? traces;
  final ProductAnalysisResponse? analysis;
  final List<String>? packaging;
  final ProductLevels? levels;

  ProductItem.fromJson(Map<String, dynamic> json)
    : name = json['name'],
      altName = json['altName'],
      barcode = json['barcode'],
      pictures = json['pictures'] != null
          ? ProductPictures.fromJson(json['pictures'])
          : null,
      quantity = json['quantity'],
      brands = (json['brands'] as List?)?.map((e) => e as String).toList(),
      stores = (json['stores'] as List?)?.map((e) => e as String).toList(),
      countries = (json['countries'] as List?)
          ?.map((e) => e as String)
          .toList(),
      manufacturingCountries = (json['manufacturingCountries'] as List?)
          ?.map((e) => e as String)
          .toList(),
      nutriScore = json['nutriScore'],
      novaScore = (json['novaScore'] as num?)?.toInt(),
      ecoScore = (json['ecoScore'] as num?)?.toInt(),
      ecoScoreGrade = json['ecoScoreGrade'],
      nutritionScore = (json['nutritionScore'] as num?)?.toDouble(),
      ingredients = json['ingredients'] != null
          ? ProductIngredients.fromJson(json['ingredients'])
          : null,
      nutrientLevels = json['nutrientLevels'] != null
          ? ProductNutrientLevels.fromJson(json['nutrientLevels'])
          : null,
      nutritionFacts = json['nutritionFacts'] != null
          ? ProductNutritionFacts.fromJson(json['nutritionFacts'])
          : null,
      additives = (json['additives'] as Map<String, dynamic>?)?.map(
        (k, v) => MapEntry(k, v as String),
      ),
      allergens = json['allergens'] != null
          ? ProductAllergens.fromJson(json['allergens'])
          : null,
      traces = json['traces'] != null
          ? ProductTraces.fromJson(json['traces'])
          : null,
      analysis = json['analysis'] != null
          ? ProductAnalysisResponse.fromJson(json['analysis'])
          : null,
      packaging = (json['packaging'] as List?)
          ?.map((e) => e as String)
          .toList(),
      levels = json['levels'] != null
          ? ProductLevels.fromJson(json['levels'])
          : null;

  Product toProduct() {
    return Product(
      barcode: barcode ?? '',
      name: name,
      altName: altName,
      picture: pictures?.front ?? pictures?.product,
      quantity: quantity,
      brands: brands,
      manufacturingCountries: manufacturingCountries,
      nutriScore: _parseNutriScore(nutriScore),
      nutriScoreLevels: _parseNutriScoreLevels(levels),
      novaScore: _parseNovaScore(novaScore),
      greenScore: _parseGreenScore(ecoScoreGrade),
      ingredients: ingredients?.list,
      ingredientsWithAllergens: ingredients?.withAllergens,
      traces: traces?.list,
      allergens: allergens?.list,
      additives: additives,
      nutrientLevels: _parseNutrientLevels(nutrientLevels),
      nutritionFacts: _parseNutritionFacts(nutritionFacts),
      containsPalmOil: ProductAnalysis.fromString(analysis?.palmOil),
      isVegan: ProductAnalysis.fromString(analysis?.vegan),
      isVegetarian: ProductAnalysis.fromString(analysis?.vegetarian),
    );
  }

  ProductNutriScore? _parseNutriScore(String? score) {
    if (score == null) return null;
    return switch (score.toUpperCase()) {
      'A' => ProductNutriScore.A,
      'B' => ProductNutriScore.B,
      'C' => ProductNutriScore.C,
      'D' => ProductNutriScore.D,
      'E' => ProductNutriScore.E,
      _ => ProductNutriScore.unknown,
    };
  }

  ProductNovaScore? _parseNovaScore(int? score) {
    if (score == null) return null;
    return switch (score) {
      1 => ProductNovaScore.group1,
      2 => ProductNovaScore.group2,
      3 => ProductNovaScore.group3,
      4 => ProductNovaScore.group4,
      _ => ProductNovaScore.unknown,
    };
  }

  ProductGreenScore? _parseGreenScore(String? score) {
    if (score == null) return null;
    return switch (score.toUpperCase()) {
      'A' => ProductGreenScore.A,
      'A+' => ProductGreenScore.APlus,
      'B' => ProductGreenScore.B,
      'C' => ProductGreenScore.C,
      'D' => ProductGreenScore.D,
      'E' => ProductGreenScore.E,
      'F' => ProductGreenScore.F,
      _ => ProductGreenScore.unknown,
    };
  }

  NutrientLevels? _parseNutrientLevels(ProductNutrientLevels? levels) {
    if (levels == null) return null;
    return NutrientLevels(
      salt: levels.salt?.level,
      saturatedFat: levels.saturatedFat?.level,
      sugars: levels.sugars?.level,
      fat: levels.fat?.level,
    );
  }

  NutritionFacts? _parseNutritionFacts(ProductNutritionFacts? facts) {
    if (facts == null) return null;
    return NutritionFacts(
      servingSize: facts.servingSize ?? '',
      calories: _parseNutriment(facts.calories),
      fat: _parseNutriment(facts.fat),
      saturatedFat: _parseNutriment(facts.saturatedFat),
      carbohydrate: _parseNutriment(facts.carbohydrate),
      sugar: _parseNutriment(facts.sugar),
      fiber: _parseNutriment(facts.fiber),
      proteins: _parseNutriment(facts.proteins),
      sodium: _parseNutriment(facts.sodium),
      salt: _parseNutriment(facts.salt),
      energy: _parseNutriment(facts.energy),
    );
  }

  Nutriment? _parseNutriment(ProductNutriment? nutriment) {
    if (nutriment == null) return null;
    return Nutriment(
      unit: nutriment.unit ?? '',
      perServing: nutriment.perServing,
      per100g: nutriment.per100g,
    );
  }

  ProductNutriScoreLevels? _parseNutriScoreLevels(ProductLevels? levels) {
    if (levels == null) return null;
    return ProductNutriScoreLevels(
      energy: _parseLevel(levels.energy),
      fiber: _parseLevel(levels.fiber),
      fruitsVegetablesLegumes: _parseLevel(levels.fruitsVegetablesLegumes),
      proteins: _parseLevel(levels.proteins),
      salt: _parseLevel(levels.salt),
      saturatedFat: _parseLevel(levels.saturatedFat),
      sugars: _parseLevel(levels.sugars),
    );
  }

  ProductNutriScoreLevel? _parseLevel(ProductLevel? level) {
    if (level == null) return null;
    return ProductNutriScoreLevel(
      points: level.points ?? 0,
      maxPoints: level.maxPoints ?? 0,
      unit: level.unit ?? '',
      value: level.value ?? 0,
      type: _parseLevelType(level.type),
    );
  }

  ProductNutriScoreLevelType _parseLevelType(String? type) {
    return switch (type) {
      'positive' => ProductNutriScoreLevelType.positive,
      'negative' => ProductNutriScoreLevelType.negative,
      _ => ProductNutriScoreLevelType.unknown,
    };
  }
}

class ProductPictures {
  final String? product;
  final String? front;
  final String? ingredients;
  final String? nutrition;

  ProductPictures.fromJson(Map<String, dynamic> json)
    : product = json['product'],
      front = json['front'],
      ingredients = json['ingredients'],
      nutrition = json['nutrition'];
}

class ProductIngredients {
  final bool? containsPalmOil;
  final List<String>? list;
  final String? withAllergens;

  ProductIngredients.fromJson(Map<String, dynamic> json)
    : containsPalmOil = json['containsPalmOil'],
      list = (json['list'] as List?)?.map((e) => e as String).toList(),
      withAllergens = json['withAllergens'];
}

class ProductNutrientLevels {
  final ProductNutrientLevel? fat;
  final ProductNutrientLevel? salt;
  final ProductNutrientLevel? saturatedFat;
  final ProductNutrientLevel? sugars;

  ProductNutrientLevels.fromJson(Map<String, dynamic> json)
    : fat = json['fat'] != null
          ? ProductNutrientLevel.fromJson(json['fat'])
          : null,
      salt = json['salt'] != null
          ? ProductNutrientLevel.fromJson(json['salt'])
          : null,
      saturatedFat = json['saturatedFat'] != null
          ? ProductNutrientLevel.fromJson(json['saturatedFat'])
          : null,
      sugars = json['sugars'] != null
          ? ProductNutrientLevel.fromJson(json['sugars'])
          : null;
}

class ProductNutrientLevel {
  final String? level;
  final double? per100g;

  ProductNutrientLevel.fromJson(Map<String, dynamic> json)
    : level = json['level'],
      per100g = (json['per100g'] as num?)?.toDouble();
}

class ProductNutritionFacts {
  final String? servingSize;
  final ProductNutriment? calories;
  final ProductNutriment? fat;
  final ProductNutriment? saturatedFat;
  final ProductNutriment? carbohydrate;
  final ProductNutriment? sugar;
  final ProductNutriment? fiber;
  final ProductNutriment? proteins;
  final ProductNutriment? sodium;
  final ProductNutriment? salt;
  final ProductNutriment? energy;

  ProductNutritionFacts.fromJson(Map<String, dynamic> json)
    : servingSize = json['servingSize'],
      calories = json['calories'] != null
          ? ProductNutriment.fromJson(json['calories'])
          : null,
      fat = json['fat'] != null ? ProductNutriment.fromJson(json['fat']) : null,
      saturatedFat = json['saturatedFat'] != null
          ? ProductNutriment.fromJson(json['saturatedFat'])
          : null,
      carbohydrate = json['carbohydrate'] != null
          ? ProductNutriment.fromJson(json['carbohydrate'])
          : null,
      sugar = json['sugar'] != null
          ? ProductNutriment.fromJson(json['sugar'])
          : null,
      fiber = json['fiber'] != null
          ? ProductNutriment.fromJson(json['fiber'])
          : null,
      proteins = json['proteins'] != null
          ? ProductNutriment.fromJson(json['proteins'])
          : null,
      sodium = json['sodium'] != null
          ? ProductNutriment.fromJson(json['sodium'])
          : null,
      salt = json['salt'] != null
          ? ProductNutriment.fromJson(json['salt'])
          : null,
      energy = json['energy'] != null
          ? ProductNutriment.fromJson(json['energy'])
          : null;
}

class ProductNutriment {
  final String? unit;
  final dynamic perServing;
  final dynamic per100g;

  ProductNutriment.fromJson(Map<String, dynamic> json)
    : unit = json['unit'],
      perServing = json['perServing'],
      per100g = json['per100g'];
}

class ProductAllergens {
  final List<String>? list;

  ProductAllergens.fromJson(Map<String, dynamic> json)
    : list = (json['list'] as List?)?.map((e) => e as String).toList();
}

class ProductTraces {
  final List<String>? list;

  ProductTraces.fromJson(Map<String, dynamic> json)
    : list = (json['list'] as List?)?.map((e) => e as String).toList();
}

class ProductAnalysisResponse {
  final String? palmOil;
  final String? vegan;
  final String? vegetarian;

  ProductAnalysisResponse.fromJson(Map<String, dynamic> json)
    : palmOil = json['palmOil'],
      vegan = json['vegan'],
      vegetarian = json['vegetarian'];
}

class ProductLevels {
  final ProductLevel? energy;
  final ProductLevel? fiber;
  final ProductLevel? fruitsVegetablesLegumes;
  final ProductLevel? proteins;
  final ProductLevel? salt;
  final ProductLevel? saturatedFat;
  final ProductLevel? sugars;

  ProductLevels.fromJson(Map<String, dynamic> json)
    : energy = json['energy'] != null
          ? ProductLevel.fromJson(json['energy'])
          : null,
      fiber = json['fiber'] != null
          ? ProductLevel.fromJson(json['fiber'])
          : null,
      fruitsVegetablesLegumes = json['fruitsVegetablesLegumes'] != null
          ? ProductLevel.fromJson(json['fruitsVegetablesLegumes'])
          : null,
      proteins = json['proteins'] != null
          ? ProductLevel.fromJson(json['proteins'])
          : null,
      salt = json['salt'] != null ? ProductLevel.fromJson(json['salt']) : null,
      saturatedFat = json['saturatedFat'] != null
          ? ProductLevel.fromJson(json['saturatedFat'])
          : null,
      sugars = json['sugars'] != null
          ? ProductLevel.fromJson(json['sugars'])
          : null;
}

class ProductLevel {
  final double? points;
  final double? maxPoints;
  final String? unit;
  final double? value;
  final String? type;

  ProductLevel.fromJson(Map<String, dynamic> json)
    : points = (json['points'] as num?)?.toDouble(),
      maxPoints = (json['maxPoints'] as num?)?.toDouble(),
      unit = json['unit'],
      value = (json['value'] as num?)?.toDouble(),
      type = json['type'];
}
