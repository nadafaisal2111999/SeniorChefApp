import 'package:flutter/material.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // تشكيلة ضخمة وواقعية لأكبر مطاعم مصر بأرقام التليفونات
    final List<Map<String, String>> deliveryOptions = [
      // البيتزا والمعجنات
      {
        'title': 'بيتزا هت (Pizza Hut)',
        'phone': '19000',
        'desc': 'أشهر بيتزا ومعجنات، توصيل سريع لحد باب البيت.',
        'time': '30 - 45 دقيقة',
        'rating': '4.5 ⭐️',
      },
      {
        'title': 'دومينوز بيتزا (Domino\'s Pizza)',
        'phone': '19610',
        'desc': 'عجينة أصلية وطعم مميز وعروض ساخنة.',
        'time': '30 - 40 دقيقة',
        'rating': '4.6 ⭐️',
      },
      {
        'title': 'بابا جونز (Papa John\'s)',
        'phone': '19272',
        'desc': 'بيتزا بلصوص الثوم الأسطوري.',
        'time': '35 - 45 دقيقة',
        'rating': '4.5 ⭐️',
      },
      {
        'title': 'بيتزا كينج',
        'phone': '19345',
        'desc': 'تنوع كبير في البيتزا والوجبات السريعة.',
        'time': '30 - 45 دقيقة',
        'rating': '4.2 ⭐️',
      },

      // الفراخ المقرمشة والبرجر
      {
        'title': 'كنتاكي (KFC)',
        'phone': '19019',
        'desc': 'دجاج مقرمش ووجبات العائلات الشهيرة.',
        'time': '25 - 40 دقيقة',
        'rating': '4.3 ⭐️',
      },
      {
        'title': 'ماكدونالدز (McDonald\'s)',
        'phone': '19991',
        'desc': 'بيج ماك، برجر سريع، وبطاطس مقرمشة.',
        'time': '20 - 35 دقيقة',
        'rating': '4.6 ⭐️',
      },
      {
        'title': 'برجر كينج (Burger King)',
        'phone': '16977',
        'desc': 'ووبر وستيك هاوس على الفحم.',
        'time': '25 - 40 دقيقة',
        'rating': '4.4 ⭐️',
      },
      {
        'title': 'هارديز (Hardee\'s)',
        'phone': '19002',
        'desc': 'سوبر ستار وبرجر مشوي غارق في الجبن.',
        'time': '30 - 45 دقيقة',
        'rating': '4.5 ⭐️',
      },
      {
        'title': 'بازوكا (Bazooka)',
        'phone': '16315',
        'desc': 'أفضل صوصات ومقرمشات الفراخ.',
        'time': '30 - 40 دقيقة',
        'rating': '4.4 ⭐️',
      },
      {
        'title': 'كوك دور (Cook Door)',
        'phone': '16999',
        'desc': 'سندوتشات دجاج وسوبريم غنية عن التعريف.',
        'time': '30 - 45 دقيقة',
        'rating': '4.3 ⭐️',
      },

      // المشويات والطواجن البيتوتية
      {
        'title': 'البرنس (إمبابة)',
        'phone': '01111221155',
        'desc': 'ملوك الكبدة، السجق، والطواجن المصرية الأصيلة.',
        'time': '40 - 60 دقيقة',
        'rating': '4.8 ⭐️',
      },
      {
        'title': 'صبحي كابر',
        'phone': '16576',
        'desc': 'أشهر مشويات وكوارع وطواجن في مصر.',
        'time': '45 - 60 دقيقة',
        'rating': '4.9 ⭐️',
      },
      {
        'title': 'العمري للمشويات',
        'phone': '19876',
        'desc': 'كباب وكفته وفراخ مشوية على الفحم.',
        'time': '35 - 50 دقيقة',
        'rating': '4.5 ⭐️',
      },
      {
        'title': 'أبو شقرة',
        'phone': '19090',
        'desc': 'تاريخ طويل في المشويات والأكل المصري.',
        'time': '40 - 55 دقيقة',
        'rating': '4.7 ⭐️',
      },

      // الكشري والأكلات الشعبية
      {
        'title': 'كشري أبو طارق',
        'phone': '16601',
        'desc': 'الملك المتفرش في الكشري المصري الأصيل.',
        'time': '25 - 40 دقيقة',
        'rating': '4.8 ⭐️',
      },
      {
        'title': 'كشري التحرير',
        'phone': '19013',
        'desc': 'الطعم السريع والدقة والصلصة الخطيرة.',
        'time': '20 - 35 دقيقة',
        'rating': '4.6 ⭐️',
      },
      {
        'title': 'زيزو كبدة ورده',
        'phone': '0223912174',
        'desc': 'ألذ سندوتشات كبدة اسكندراني شارع الجيش.',
        'time': '30 - 45 دقيقة',
        'rating': '4.7 ⭐️',
      },
      {
        'title': 'الجحش للفول والطعمية',
        'phone': '0223902342',
        'desc': 'أجمل فطار مصري (فول، طعمية، باذنجان).',
        'time': '20 - 35 دقيقة',
        'rating': '4.8 ⭐️',
      },

      // السندوتشات السريعة والشاورما
      {
        'title': 'أبو عمار السوري',
        'phone': '01111192939',
        'desc': 'أشهر شاورما سوري وفتة بالثومية.',
        'time': '25 - 40 دقيقة',
        'rating': '4.7 ⭐️',
      },
      {
        'title': 'المطعم السوري',
        'phone': '19123',
        'desc': 'سندوتشات شاورما دجاج ولسان عصفور.',
        'time': '30 - 45 دقيقة',
        'rating': '4.4 ⭐️',
      },
      {
        'title': 'الحواوشي البلدي (الكلبلاح)',
        'phone': '19777',
        'desc': 'حواوشي بلدي أصلي على الفحم.',
        'time': '30 - 40 دقيقة',
        'rating': '4.5 ⭐️',
      },

      // الحلويات
      {
        'title': 'العبد (El Abd)',
        'phone': '16438',
        'desc': 'أشهر حلويات شرقية، غربية، وآيس كريم.',
        'time': '30 - 45 دقيقة',
        'rating': '4.8 ⭐️',
      },
      {
        'title': 'تسيباس (Tseppas)',
        'phone': '19555',
        'desc': 'تورته، جاتوه، وحلويات شرقية راقية.',
        'time': '30 - 45 دقيقة',
        'rating': '4.7 ⭐️',
      },
      {
        'title': 'البابلي للحلويات',
        'phone': '19222',
        'desc': 'أحلى بسبوسة وكنافة سخنة.',
        'time': '25 - 40 دقيقة',
        'rating': '4.6 ⭐️',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        title: const Text(
          'دليل مطاعم الديليفري 🛵📞',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: deliveryOptions.length,
        itemBuilder: (context, index) {
          final restaurant = deliveryOptions[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.green.shade100, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ListTile(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('رقم الخط الساخن لـ ${restaurant['title']}: ${restaurant['phone']}'),
                    duration: const Duration(seconds: 3),
                  ),
                );
              },
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.phone_in_talk_rounded,
                  color: Colors.green,
                  size: 28,
                ),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      restaurant['title']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ),
                  Text(
                    restaurant['rating']!,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      restaurant['desc']!,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.access_time_rounded, size: 14, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              restaurant['time']!,
                              style: const TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: Colors.green.shade200),
                              ),
                              child: Text(
                                'الخط الساخن: ${restaurant['phone']}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}