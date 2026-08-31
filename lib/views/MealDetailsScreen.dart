import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:translator/translator.dart';
import '../api_servis/remote_data_source.dart';
import '../models/food_models.dart';

class Detailsscreen extends StatefulWidget {
  final String mealId;
  const Detailsscreen({super.key, required this.mealId});

  @override
  State<Detailsscreen> createState() => _DetailsscreenState();
}

class _DetailsscreenState extends State<Detailsscreen> {
  final Box _favoritesBox = Hive.box('favorites_box'); // تعريف البوكس هنا بطريقة صحيحة

  RemoteDataSource dataSource = RemoteDataSource();
  GoogleTranslator translator = GoogleTranslator();

  FoodModels? mealDetails;
  bool isLoading = true;
  bool isArabic = true;

  String arabicInstructions = '';
  String englishInstructions = '';
  List<String> arabicIngredients = [];
  List<String> englishIngredients = [];

  @override
  void initState() {
    super.initState();
    fetchAndTranslateDetails();
  }

  Future<void> fetchAndTranslateDetails() async {
    final details = await dataSource.getMealDetails(widget.mealId);

    if (details != null) {
      englishInstructions = details.strInstructions;
      englishIngredients = details.ingredients;

      var translation = await translator.translate(details.strInstructions, from: 'en', to: 'ar');
      arabicInstructions = translation.text;

      List<String> tempArIng = [];
      for (var ing in englishIngredients) {
        var transIng = await translator.translate(ing, from: 'en', to: 'ar');
        tempArIng.add(transIng.text);
      }
      arabicIngredients = tempArIng;

      setState(() {
        mealDetails = details;
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String currentInstructions = isArabic ? arabicInstructions : englishInstructions;
    List<String> currentIngredients = isArabic ? arabicIngredients : englishIngredients;

    return Scaffold(
      appBar: AppBar(
        title: Text(mealDetails?.strMeal ?? 'تفاصيل الطعام'),
        centerTitle: true,
        actions: [
          // زرار المفضلة
          IconButton(
            icon: Icon(
              _favoritesBox.containsKey(widget.mealId)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.red,
            ),
            tooltip: 'حفظ في المفضلة',
            onPressed: () {
              setState(() {
                if (_favoritesBox.containsKey(widget.mealId)) {
                  _favoritesBox.delete(widget.mealId);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم إزالة الأكلة من المفضلة')),
                  );
                } else {
                  _favoritesBox.put(widget.mealId, true);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم إضافة الأكلة للمفضلة 💙')),
                  );
                }
              });
            },
          ),
          // زرار تغيير اللغة
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: 'تغيير اللغة',
            onPressed: () {
              setState(() {
                isArabic = !isArabic;
              });
            },
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : mealDetails == null
          ? const Center(child: Text('عذراً، لم نتمكن من جلب البيانات'))
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                mealDetails!.strMealThumb,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              mealDetails!.strMeal,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 18, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  isArabic ? 'الدولة: ${mealDetails!.strCountry}' : 'Country: ${mealDetails!.strCountry}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
            const Divider(height: 30),
            Text(
              isArabic ? 'المكونات:' : 'Ingredients:',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ...currentIngredients.map((ingredient) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  const Icon(Icons.fiber_manual_record, size: 8, color: Colors.orange),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      ingredient,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            )),
            const Divider(height: 30),
            Text(
              isArabic ? 'طريقة التحضير:' : 'Instructions:',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              currentInstructions,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}