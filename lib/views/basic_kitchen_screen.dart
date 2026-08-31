import 'package:flutter/material.dart';

import '../New/DeliveryScreen.dart';
import '../New/MomFoodScreen.dart';
import '../New/OurFoodScreen.dart';
import '../New/QuickFoodScreen.dart';

class BasicKitchenScreen extends StatelessWidget {
  const BasicKitchenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        title: const Text(
          'دليل المطبخ السريع 🍳',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. أكل ماما
          _buildSectionCard(
            context,
            title: 'أكل ماما 🍲',
            subtitle: 'الأكل البيتتي الدافي (رز، صينية بطاطس، ملوخية)',
            color: Colors.orange.shade50,
            borderColor: Colors.orange.shade200,
            iconColor: Colors.orange.shade800,
            icon: Icons.home_rounded,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MomFoodScreen()),
              );
            },
          ),
          const SizedBox(height: 16),

          // 2. أي حاجة ع السريع
          _buildSectionCard(
            context,
            title: 'أي حاجة ع السريع 🍳',
            subtitle: 'منقذ الجوع والوقت (بيض، تونة، سندوتشات سريعة)',
            color: Colors.amber.shade50,
            borderColor: Colors.amber.shade200,
            iconColor: Colors.amber.shade800,
            icon: Icons.flash_on_rounded,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const QuickFoodScreen()),
              );
            },
          ),
          const SizedBox(height: 16),

          // 3. أكلنا بتاعنا (سفرة الشباب)
          _buildSectionCard(
            context,
            title: 'الاكل بتاعنا 🍟',
            subtitle: 'المكرونة، البانيه، والبطاطس المحمرة',
            color: Colors.blue.shade50,
            borderColor: Colors.blue.shade200,
            iconColor: Colors.blue.shade800,
            icon: Icons.fastfood_rounded,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OurFoodScreen()),
              );
            },
          ),
          const SizedBox(height: 16),

          // 4. ريح نفسك وتعال
          _buildSectionCard(
            context,
            title: 'ريح نفسك',
            subtitle: 'أهم أرقام المطاعم والديليفري للأزمات',
            color: Colors.green.shade50,
            borderColor: Colors.green.shade200,
            iconColor: Colors.green.shade800,
            icon: Icons.phone_in_talk_rounded,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DeliveryScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  // دالة مساعدة لعمل تصميم الكاردز بشكل موحد وشيك
  Widget _buildSectionCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required Color color,
        required Color borderColor,
        required Color iconColor,
        required IconData icon,
        required VoidCallback onTap,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 28, color: iconColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}