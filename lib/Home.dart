import 'package:flutter/material.dart';
import 'favorite.dart';



// قائمة مفضلة عالمية
List<String> favoriteBooks = [];

class Home extends StatelessWidget {
  // تحديد النوع بدقة لتجنب أي أخطاء
  final List<Map<String, String>> categories = [
    {"name": "دينية", "image": "images/1.jpg"},
    {"name": "روايات", "image": "images/2.jpg"},
    {"name": "علوم", "image": "images/6.jpg"},
    {"name": "تاريخ", "image": "images/4.jpg"},
    {"name": "تطوير ذات", "image": "images/5.jpg"},
    {"name": "أطفال", "image": "images/3.jpg"},
  ];

  // قائمة كتب لكل تصنيف
  final Map<String, List<String>> books = {
    "دينية": [
      "القرآن الكريم",
      "رياض الصالحين",
      "زاد المعاد",
      "الفوائد",
      "الأربعون النووية",
      "الفقه الإسلامي وأدلته",
      "الأسماء الحسنى ومعانيها",
      "تفسير الجلالين",
      "إحياء علوم الدين",
      "التحفة السنية",
      "جامع العلوم والحكم",
      "الفتاوى الكبرى",
      "الطب النبوي",
      "حياة الصحابة",
      "الرسائل العلمية"
    ],
    "روايات": [
      "رجال في الشمس",
      "أولاد حارتنا",
      "موسم الهجرة إلى الشمال",
      "ثلاثية نجيب محفوظ",
      "عائد إلى حيفا",
      "الخبز الحافي",
      "اللص والكلاب",
      "دموع على الخدين",
      "ذاكرة الجسد",
      "طيور الظلام",
      "ساق البامبو",
      "على باب مصر",
      "البؤساء",
      "مدن الملح",
      "حكاية زهرة"
    ],
    "علوم": [
      "عالم الفيزياء",
      "مقدمة في الكيمياء",
      "أساسيات الأحياء",
      "الكون من منظور علمي",
      "الرياضيات المبسطة",
      "التقنية الحديثة",
      "الذكاء الاصطناعي",
      "أسس الهندسة",
      "علم البيئة",
      "الفيزياء الكلاسيكية",
      "الكيمياء العضوية",
      "علوم الأرض",
      "التكنولوجيا الحيوية",
      "علم الفلك للأطفال",
      "الروبوتات الذكية"
    ],
    "تاريخ": [
      "تاريخ العرب قبل الإسلام",
      "حروب الصليبيين",
      "الدولة العثمانية",
      "تاريخ مصر الحديث",
      "تاريخ فلسطين",
      "سقوط بغداد",
      "تاريخ المغرب",
      "الأندلس",
      "الثورة الفرنسية",
      "الحضارة الفرعونية",
      "الحضارة الإسلامية",
      "الحروب العالمية",
      "تاريخ الرياضة",
      "الفتوحات الإسلامية",
      "تاريخ الأدب العربي"
    ],
    "تطوير ذات": [
      "العادات السبع للناس الأكثر فعالية",
      "قوة التفكير الإيجابي",
      "كيف تكسب الأصدقاء وتؤثر في الناس",
      "فن إدارة الوقت",
      "الذكاء العاطفي",
      "أسرار النجاح",
      "تحقيق الأهداف",
      "قوة العقل الباطن",
      "التفكير الإبداعي",
      "مهارات التواصل",
      "القيادة الفعالة",
      "تحفيز الذات",
      "إتقان الذات",
      "إدارة الضغوط",
      "النجاح في العمل"
    ],
    "أطفال": [
      "سندباد البحري",
      "علاء الدين والمصباح",
      "ليلى والذئب",
      "حكايات ألف ليلة وليلة",
      "الأميرة النائمة",
      "قصة الأرنب والسلحفاة",
      "الساحر أوز",
      "الأميرة والضفدع",
      "مغامرات توم سوير",
      "حكايات الحيوان",
      "سلسلة مغامرات هاري",
      "رحلات جولي فيكتور",
      "قصص قبل النوم",
      "عالم الديناصورات",
      "رحلة إلى الفضاء"
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 26, 123, 115),
        title: const Text("📚 مكتبة إقراء"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            return CategoryCard(
              title: category["name"]!,
              image: category["image"]!,
              books: books[category["name"]!] ?? [],
            );
          },
        ),
      ),
      backgroundColor: const Color.fromARGB(153, 230, 230, 231),
    );
  }
}

class CategoryCard extends StatefulWidget {
  final String title;
  final String image;
  final List<String> books;

  const CategoryCard({
    Key? key,
    required this.title,
    required this.image,
    required this.books,
  }) : super(key: key);

  @override
  _CategoryCardState createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryBooksScreen(
              title: widget.title,
              books: widget.books,
            ),
          ),
        );
      },
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
            image: DecorationImage(
              image: AssetImage(widget.image),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.35),
                BlendMode.darken,
              ),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            widget.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black45,
                  offset: Offset(1, 1),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CategoryBooksScreen extends StatefulWidget {
  final String title;
  final List<String> books;

  const CategoryBooksScreen({
    Key? key,
    required this.title,
    required this.books,
  }) : super(key: key);

  @override
  _CategoryBooksScreenState createState() => _CategoryBooksScreenState();
}

class _CategoryBooksScreenState extends State<CategoryBooksScreen> {
  late List<bool> _favorites;

  @override
  void initState() {
    super.initState();
    _favorites = widget.books.map((book) => favoriteBooks.contains(book)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          backgroundColor: const Color.fromARGB(255, 49, 152, 152),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView.builder(
            itemCount: widget.books.length,
            itemBuilder: (context, index) {
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue.shade200,
                    child: Text(
                      "${index + 1}",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(
                    widget.books[index],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      _favorites[index] ? Icons.favorite : Icons.favorite_border,
                      color: _favorites[index] ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _favorites[index] = !_favorites[index];

                        if (_favorites[index]) {
                          if (!favoriteBooks.contains(widget.books[index])) {
                            favoriteBooks.add(widget.books[index]);
                          }
                        } else {
                          favoriteBooks.remove(widget.books[index]);
                        }
                      });
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
