import 'package:flutter/material.dart';
import '../api_servis/remote_data_source.dart';
import '../models/food_models.dart';
import 'category_meals_screen.dart';


class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final RemoteDataSource _remoteDataSource = RemoteDataSource();
  late Future<List<CategoryModel>> _categoriesFuture; // متغير لتخزين الـ Future اللي جاي من الـ API

  @override
  void initState() {
    super.initState();
    _categoriesFuture = _remoteDataSource.getCategories(); // جلب البيانات من الـ API عند بداية الصفحة
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        elevation: 0,
        title: const Text(
          'تصنيفات الأكلات',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<CategoryModel>>(
        future: _categoriesFuture, // جلب البيانات من الـ API


        //هندله الكود من ال errors
       //===============================================================================
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) { // لو البيانات لسه بتتحمل
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF1E3A8A)),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'حدث خطأ في تحميل البيانات',
                style: TextStyle(color: Colors.grey.shade700, fontSize: 15),
              ),
            );
          }
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'لا توجد تصنيفات متاحة حالياً',
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
            );
          }

         // =============================================================================

          final categories = snapshot.data!; // لو البيانات اتحملت بنجاح، هنخزنها في متغير categories

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), // padding داخلي للكارد
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      category.strCategoryThumb, // صورة التصنيف
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 30),
                    ),
                  ),
                  title: Text(
                    category.strCategory, // اسم التصنيف
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  subtitle: Text(
                    category.strCategoryDescription, // وصف التصنيف
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Color(0xFF9CA3AF)),
                  onTap: () {
                    // الانتقال لصفحة الأكلات التابعة للتصنيف ده
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MealsByCategoryScreen(categoryName: category.strCategory),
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