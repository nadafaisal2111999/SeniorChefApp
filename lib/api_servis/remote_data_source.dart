  import 'dart:convert';
  import 'package:http/http.dart' as http;
  import '../models/food_models.dart';

  class RemoteDataSource {

    getfood() async {
      final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=Dessert'); // جلب الأكلات من الـ API
      final result = await http.get(url); // تنفيذ طلب GET للـ API
      final ResultAfterDecode = jsonDecode(result.body); // تحويل البيانات من JSON إلى Map
      List foodCategories = ResultAfterDecode['meals']; //
      return foodCategories.map((e) => FoodModels.fromjson(e)).toList();
    }

    Future<FoodModels?> getMealDetails(String id) async {
      final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id');
      final result = await http.get(url);
      if (result.statusCode == 200) {
        final data = jsonDecode(result.body);
        List meals = data['meals'];
        if (meals.isNotEmpty) {
          return FoodModels.fromjson(meals[0]);
        }
      }
      return null;
    }

    // دالة لجلب لستة الدول (Areas)
    Future<List<AreaModel>> getAreas() async {
      final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/list.php?a=list');
      final result = await http.get(url);
      if (result.statusCode == 200) {
        final data = jsonDecode(result.body);
        List areasList = data['meals'] ?? [];
        List<AreaModel> allAreas = areasList.map((e) => AreaModel.fromJson(e)).toList();

        List<AreaModel> validAreas = [];
        for (var area in allAreas) {
          final mealUrl = Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?a=${area.strArea}');
          final mealResult = await http.get(mealUrl);
          if (mealResult.statusCode == 200) {
            final mealData = jsonDecode(mealResult.body);
            if (mealData['meals'] != null && (mealData['meals'] as List).isNotEmpty) {
              validAreas.add(area);
            }
          }
        }
        return validAreas;
      }
      return [];
    }

    // دالة لجلب الأكلات حسب الدولة المختارة
    Future<List<FoodModels>> getMealsByArea(String areaName) async {
      final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?a=$areaName');
      final result = await http.get(url);
      if (result.statusCode == 200) {
        final data = jsonDecode(result.body);
        List mealsList = data['meals'] ?? [];
        return mealsList.map((e) => FoodModels.fromjson(e)).toList();
      }
      return [];
    }

    // دالة لجلب لستة تصنيفات الأكلات (Categories)
    Future<List<CategoryModel>> getCategories() async {
      final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php');
      final result = await http.get(url);
      if (result.statusCode == 200) {
        final data = jsonDecode(result.body);
        List categoriesList = data['categories'] ?? [];
        return categoriesList.map((e) => CategoryModel.fromJson(e)).toList();
      }
      return [];
    }

    // دالة لجلب الأكلات حسب التصنيف المختار
    Future<List<FoodModels>> getMealsByCategory(String categoryName) async {
      final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$categoryName');
      final result = await http.get(url);
      if (result.statusCode == 200) {
        final data = jsonDecode(result.body);
        List mealsList = data['meals'] ?? [];
        return mealsList.map((e) => FoodModels.fromjson(e)).toList();
      }
      return [];
    }

    // دالة البحث عن الأكلات
    Future<List<FoodModels>> searchMeals(String query) async {
      final url = Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=$query');
      final result = await http.get(url);
      if (result.statusCode == 200) {
        final data = jsonDecode(result.body);
        if (data['meals'] != null) {
          List mealsList = data['meals'];
          return mealsList.map((e) => FoodModels.fromjson(e)).toList();
        }
      }
      return [];
    }
  }