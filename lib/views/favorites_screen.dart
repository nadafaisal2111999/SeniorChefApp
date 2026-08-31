import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../api_servis/remote_data_source.dart';
import '../models/food_models.dart';
import 'MealDetailsScreen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final RemoteDataSource _remoteDataSource = RemoteDataSource();
  final Box _favoritesBox = Hive.box('favorites_box');

  @override
  Widget build(BuildContext context) {
    // نجيب كل الـ IDs أو المفاتيح اللي المستخدم حفظها في الـ Hive
    final favoriteIds = _favoritesBox.keys.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        title: const Text(
          'الأكلات المحفوظة 💙',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: favoriteIds.isEmpty
          ? const Center(
        child: Text(
          'لسه مفيش أكلات محفوظة في المفضلة 🍳',
          style: TextStyle(fontSize: 16, color: Color(0xFF6B7280)),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favoriteIds.length,
        itemBuilder: (context, index) {
          final mealId = favoriteIds[index].toString();

          // بنجيب بيانات الأكلة من الـ API باستخدام الـ id بتاعها
          return FutureBuilder<FoodModels?>(
            future: _remoteDataSource.getMealDetails(mealId), // تأكدي إن دالة جلب التفاصيل بالـ ID موجودة عندك في الـ RemoteDataSource
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Center(child: SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))),
                );
              }
              if (!snapshot.hasData || snapshot.data == null) {
                return const SizedBox();
              }

              final meal = snapshot.data!;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
                ),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      meal.strMealThumb,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    meal.strMeal,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        _favoritesBox.delete(mealId); // حذفها من الـ Hive
                      });
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Detailsscreen(mealId: meal.idMeal),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}