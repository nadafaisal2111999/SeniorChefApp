import 'package:flutter/material.dart';
import '../api_servis/remote_data_source.dart';
import '../models/food_models.dart';
import 'area_meals_screen.dart';

class AreasScreen extends StatefulWidget {
  const AreasScreen({super.key});

  @override
  State<AreasScreen> createState() => _AreasScreenState();
}

class _AreasScreenState extends State<AreasScreen> {
  final RemoteDataSource _remoteDataSource = RemoteDataSource();
  late Future<List<AreaModel>> _areasFuture;

  @override
  void initState() {
    super.initState();
    _areasFuture = _remoteDataSource.getAreas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        elevation: 0,
        title: const Text(
          'دول الأكلات', // تعديل النص هنا
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<AreaModel>>(
        future: _areasFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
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
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'لا توجد دول متاحة حالياً', // تعديل النص هنا
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
            );
          }

          final areas = snapshot.data!; // تغيير اسم المتغير لدلالة أصح

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: areas.length,
            itemBuilder: (context, index) {
              final area = areas[index]; // تغيير اسم المتغير لدلالة أصح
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
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: Text(
                    area.strArea, // اسم الدولة
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Color(0xFF9CA3AF)),
                  onTap: () {
                    // الانتقال لصفحة الأكلات التابعة للدولة
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MealsByAreaScreen(areaName: area.strArea),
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