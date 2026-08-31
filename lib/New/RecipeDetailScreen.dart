import 'package:flutter/material.dart';

class RecipeDetailScreen extends StatelessWidget {
  final String title;
  final String ingredients;
  final String steps;

  const RecipeDetailScreen({
    super.key,
    required this.title,
    required this.ingredients,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontSize: 16)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E3A8A),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة أو أيقونة تعبيرية
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.orange.shade200, width: 1.5),
              ),
              child: const Icon(Icons.restaurant_menu_rounded, size: 70, color: Colors.orange),
            ),
            const SizedBox(height: 20),

            // عنوان الأكلة
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1F2937)),
            ),
            const SizedBox(height: 16),

            // كارد المكونات
            _buildSectionBox(
              title: 'المكونات الأساسية 🛒',
              content: ingredients,
              color: Colors.blue.shade50,
              borderColor: Colors.blue.shade200,
            ),
            const SizedBox(height: 16),

            // كارد خطوات التحضير
            _buildSectionBox(
              title: 'خطوات التحضير 👩‍🍳',
              content: steps,
              color: Colors.orange.shade50,
              borderColor: Colors.orange.shade200,
            ),
          ],
        ),
      ),
    );
  }

  // دالة لتصميم كاردات المكونات والخطوات بشكل شيك
  Widget _buildSectionBox({required String title, required String content, required Color color, required Color borderColor}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1F2937)),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(fontSize: 15, height: 1.6, color: Color(0xFF4B5563)),
          ),
        ],
      ),
    );
  }
}