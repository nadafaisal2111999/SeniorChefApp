import 'package:flutter/foundation.dart';

class FoodModels {
  final String strMeal; // اسم الأكلة
  final String strMealThumb;
  final String strCountry;
  final String idMeal;
  final String strInstructions; // نص طريقة التحضير
  final List<String> ingredients; // لستة لتخزين المكونات مع المقادير

  FoodModels({
    required this.strMeal,
    required this.strMealThumb,
    required this.strCountry,
    required this.idMeal,
    required this.strInstructions,
    required this.ingredients,
  });

  factory FoodModels.fromjson(Map<String, dynamic> json) {
    List<String> loadedIngredients = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        final measureStr = (measure != null && measure.toString().trim().isNotEmpty) ? ' - $measure' : '';
        loadedIngredients.add('$ingredient$measureStr');
      }
    }

    return FoodModels(
      strMeal: json['strMeal'] ?? '',
      strMealThumb: json['strMealThumb'] ?? '',
      strCountry: json['strArea'] ?? '',
      idMeal: json['idMeal'] ?? '',
      strInstructions: json['strInstructions'] ?? '',
      ingredients: loadedIngredients,
    );
  }
}


// مودل خاص بالدول (Areas)

class AreaModel {
  final String strArea; //  اسم الدولة

  AreaModel({required this.strArea});

  factory AreaModel.fromJson(Map<String, dynamic> json) {
    return AreaModel(
      strArea: json['strArea'] ?? '', //  جلب اسم الدولة من الـ API
    );
  }
}


//  مودل خاص بتصنيفات الأكلات (Categories)

class CategoryModel {
  final String strCategory; //  اسم التصنيف (مثل Seafood, Dessert...)
  final String strCategoryThumb; //  صورة التصنيف
  final String strCategoryDescription; //  وصف مختصر للتصنيف

  CategoryModel({
    required this.strCategory,
    required this.strCategoryThumb,
    required this.strCategoryDescription,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      strCategory: json['strCategory'] ?? '',
      strCategoryThumb: json['strCategoryThumb'] ?? '',
      strCategoryDescription: json['strCategoryDescription'] ?? '',
    );
  }
}