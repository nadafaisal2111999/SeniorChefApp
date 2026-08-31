import 'package:flutter/material.dart';
import '../api_servis/remote_data_source.dart';
import '../models/food_models.dart';
import 'areas_screen.dart';
import 'basic_kitchen_screen.dart';
import 'categories_screen.dart';
import 'MealDetailsScreen.dart';
import 'favorites_screen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final RemoteDataSource _remoteDataSource = RemoteDataSource();
  final TextEditingController _searchController = TextEditingController();
  List<FoodModels> _searchResults = [];
  bool _isSearching = false;

  // لستة الأكلات البيتي المصرية عشان الاختيار العشوائي
  final List<Map<String, String>> localKitchenMeals = [
    {
      'title': 'صينية بطاطس بالفراخ مع رز بالشعرية 🥔',
      'desc': 'أكلة المصريين الرسمية اللي مفيش عليها خلاف وطعمها يدفّي.'
    },
    {
      'title': 'محشي مشكل (كرنب وبذنجان) مع شوربة لسان عصفور 🥬',
      'desc': 'تعب بس الطعم يستاهل، أكلة العزومات والجمعات العائلية.'
    },
    {
      'title': 'مكرونة بشاميل باللحمة المفرومة 🍝',
      'desc': 'الجوهرة الساخنة اللي بتطلع من الفرن تداوي أي زعل.'
    },
    {
      'title': 'ملوخية سبز وخل وفص ثوم مع فراخ مشوية 🌿',
      'desc': 'الشهقة اللي بتظبط المزاج وتفتح النفس على الأكل.'
    },
    {
      'title': 'بامية باللحمة المعصورة مع رز أبيض 🥩',
      'desc': 'طاجن بيتوتي أصلي بريحة الفلفل والثوم.'
    },
    {
      'title': 'كشري مصري بالدقة والصلصة الحارة 🧄',
      'desc': 'ملك الأكلات الشعبية السريعة والمليانة طاقة.'
    },
    // الـ 20 الجداد
    {
      'title': 'رقاق باللحمة المفرومة 🥮',
      'desc': 'مقرمش من بره وطري من جوه، أساسي في أي عزومة مصرية.'
    },
    {
      'title': 'فتة عوانس (باللحمة والخل والثوم) 🍖',
      'desc': 'الريحة اللي بتجيب آخر الشارع، عيش محمص ورز وخل وثوم.'
    },
    {
      'title': 'حواوشي بيتي في العيش البلدي 🥙',
      'desc': 'لحمة مفرومة ببصل وفلفل حار جوه العيش وداخل الفرن أو الطاسة.'
    },
    {
      'title': 'مسقعة بالبذنجان واللحمة المفرومة في الفرن 🍆',
      'desc': 'طاجن مسقعة سبايسي يشخلل الدماغ.'
    },
    {
      'title': 'كبدة إسكندراني بالثوم والفلفل الأخضر 🍳',
      'desc': 'سندوتشات كبدة سريعة وسخنة على اصولها.'
    },
    {
      'title': 'شوربة عدس أصفر بالعيش الماصح والليمون 🥣',
      'desc': 'بطل الشتاء الرسمي، يدفّي ويظبط المزاج.'
    },
    {
      'title': 'صينية صقور (فراخ بالبطاطس والبصل والمشروم) 🍗',
      'desc': 'أكلة سهلة وسريعة ومنقذة في الأيام الزحمة.'
    },
    {
      'title': 'بازلاء (بسلة) باللحمة والجزر مع رز بالشعرية 🫛',
      'desc': 'طبيخ بيتي أصيل مسكر ولذيذ.'
    },
    {
      'title': 'فاصوليا خضراء بالصلصة مع رز أبيض 🍛',
      'desc': 'أكل ماما الخفيف والصحي المريح للمعدة.'
    },
    {
      'title': 'قلقاس بسلق وكسبرة مع شوربة لحمة 🥬',
      'desc': 'الأكلة الخضراء اللي ليها عشاقها المتيمين بيها.'
    },
    {
      'title': 'كفتة داوود باشا مع صلصة طماطم ورز أبيض 🧆',
      'desc': 'كورات لحمة مفرومة بصوص الطماطم الساخن واللذيذ.'
    },
    {
      'title': 'سجق مصري بلدي بصلصة الطماطم والفلفل 🌶️',
      'desc': 'سجق شرقي بخلطة تفتح النفس على الأكل.'
    },
    {
      'title': 'طاجن إلسان عصفور باللحمة في الفرن 🍲',
      'desc': 'مكرونة لسان عصفور متشربة الشوربة ودايبة دوب.'
    },
    {
      'title': 'سردين أو مكريل صينية في الفرن بالبطاطس 🐟',
      'desc': 'تغيير عن الفراخ واللحمة، أكلة بحرية على طريقتنا.'
    },
    {
      'title': 'فطير مشلتت مصري مع عسل ومش وجبنة قريش 🥞',
      'desc': 'أكلة الفلاحين السמرة اللي تفتح النفس وتديك طاقة.'
    },
    {
      'title': 'مكرونة بالصلصة الحمراء وفراخ بانيه مقرمشة 🍗',
      'desc': 'الأكل العشقي السريع اللي كل الناس بتحبه بلا استثناء.'
    },
    {
      'title': 'طاجن ورق عنب بالكوارع أو اللحم 🍃',
      'desc': 'مزمار الطبخ المصري الأصيل، دسم وفاخر.'
    },
    {
      'title': 'بيض بالبسطرمة مع طاسة فول بالزبدة الفلاحي 🍳',
      'desc': 'عشاء أو فطار جامد يحل أزمة أي وقت متأخر.'
    },
    {
      'title': 'شاورما دجاج بيتي سوري مع تومية 🌯',
      'desc': 'شاورما سريعة في العيش السوري مع صوص الثومية الخطير.'
    },
    {
      'title': 'بصارة مصرية بالفول المجروش والخضرة 🥣',
      'desc': 'أكلة الأصول والمزاج العالي مع البصل المكرمل المقرمش.'
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (query) async {
              if (query.trim().isEmpty) {
                setState(() {
                  _searchResults = [];
                  _isSearching = false;
                });
                return;
              }

              setState(() => _isSearching = true);
              final results = await _remoteDataSource.searchMeals(query);
              setState(() {
                _searchResults = results;
                _isSearching = false;
              });
            },
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'ابحث عن أكلة لذيذة...',
              hintStyle: const TextStyle(color: Colors.white70, fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: Colors.white70, size: 20),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear, color: Colors.white70, size: 18),
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _searchResults = [];
                    _isSearching = false;
                  });
                  FocusScope.of(context).unfocus();
                },
              )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            tooltip: 'الأكلات المفضله',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavoritesScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: _searchResults.isNotEmpty || (_isSearching && _searchController.text.isNotEmpty)
          ? _isSearching && _searchResults.isEmpty
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF1E3A8A)))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _searchResults.length,
        itemBuilder: (context, index) {
          final meal = _searchResults[index];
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
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Color(0xFF9CA3AF)),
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
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // كارد مفاجأة المطبخ اليوم
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BasicKitchenScreen()),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'مفاجأة المطبخ اليوم! 🍳',
                        style: TextStyle(
                          color: Colors.amber,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'جاهزة لتصبحي شيف عالمية وتنقذي الموقف أخیراً؟',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // عنوان قسم التصنيفات
            const Text(
              'التصنيفات الرئيسية',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 16),

            // شبكة أزرار التصنيفات
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.25,
              children: [
                _buildCategoryCard(
                  title: 'تصنيفات الدول',
                  icon: Icons.public,
                  color: Colors.blue.shade50,
                  iconColor: const Color(0xFF1E3A8A),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AreasScreen(),
                      ),
                    );
                  },
                ),
                _buildCategoryCard(
                  title: 'تصنيفات الأكلات',
                  icon: Icons.restaurant_menu,
                  color: Colors.orange.shade50,
                  iconColor: Colors.orange.shade800,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CategoriesScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),

            // كارد أكلة عشوائية (بيتي مصري)
            GestureDetector(
              onTap: () {
                localKitchenMeals.shuffle();
                final randomMeal = localKitchenMeals.first;

                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    title: const Text('🎯 مقترح النهاردة:'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          randomMeal['title']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E3A8A),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          randomMeal['desc']!,
                          style: const TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('تمام، تسلم ايدي!', style: TextStyle(color: Color(0xFF1E3A8A))),
                      ),
                    ],
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.casino_rounded,
                        color: Colors.amber,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'مش عارفة تاكلي إيه النهارده؟ 🤔',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'اضغطي هنا عشان نختارلك أكلة بيتي تنقذ الموقف!',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white70,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required IconData icon,
    required Color color,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 24, color: iconColor),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF374151),
              ),
            ),
          ],
        ),
      ),
    );
  }
}