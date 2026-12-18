import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MinbarAlOmahApp());
}

const Color forest = Color(0xFF123C32);
const Color gold = Color(0xFFC9A45C);
const Color paper = Color(0xFFF7F4EC);

class MinbarAlOmahApp extends StatelessWidget {
  const MinbarAlOmahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'منبر الأمة',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: paper,
        colorScheme: ColorScheme.fromSeed(seedColor: forest, primary: forest),
        fontFamily: 'sans-serif',
        appBarTheme: const AppBarTheme(
          backgroundColor: forest,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String query = '';

  static const categories = <String>[
    'المناسبات والمواسم الهجرية',
    'السيرة النبوية',
    'الأنبياء والصحابة',
    'العبادات والطاعات',
    'الأخلاق والآداب',
    'الأسرة وتربية الأبناء',
    'الشباب وقضايا المجتمع',
    'التوبة والآخرة',
    'المعاملات والحقوق',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('منبر الأمة', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'حول التطبيق',
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'منبر الأمة',
              applicationVersion: '1.0.0',
              applicationLegalese: 'موسوعة خطب الجمعة',
            ),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: IndexedStack(
        index: tab,
        children: [
          _home(),
          _categories(),
          const _SavedPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'الأقسام'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'المفضلة'),
        ],
      ),
    );
  }

  Widget _home() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: forest,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: gold, width: 1.4),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('منبر الأمة', style: TextStyle(color: gold, fontSize: 27, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('موسوعة خطب الجمعة', style: TextStyle(color: Colors.white, fontSize: 17)),
              SizedBox(height: 5),
              Text('خطب مرتبة، موثقة، وجاهزة للإلقاء', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          textDirection: TextDirection.rtl,
          onChanged: (value) => setState(() => query = value.trim()),
          decoration: InputDecoration(
            hintText: 'ابحث عن موضوع أو خطبة',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 20),
        const Text('أقسام الموسوعة', textDirection: TextDirection.rtl,
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: forest)),
        const SizedBox(height: 10),
        ...categories.where((c) => c.contains(query)).map((category) => Card(
          elevation: 0,
          color: Colors.white,
          child: ListTile(
            leading: const CircleAvatar(backgroundColor: Color(0xFFECE5D5), child: Icon(Icons.menu_book, color: forest)),
            title: Text(category, textDirection: TextDirection.rtl, style: const TextStyle(fontWeight: FontWeight.w600)),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => setState(() => tab = 1),
          ),
        )),
        const SizedBox(height: 12),
        const Text(
          'سيُضاف محتوى الخطب بعد مراجعته وتوثيق أدلته الشرعية، مع ترتيب المناسبات وفق التواريخ المعتبرة.',
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black54, height: 1.7),
        ),
      ],
    );
  }

  Widget _categories() {
    final filtered = categories.where((c) => c.contains(query)).toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('أقسام الخطب', textDirection: TextDirection.rtl,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: forest)),
        const SizedBox(height: 12),
        ...filtered.map((category) => Card(
          color: Colors.white,
          elevation: 0,
          child: ListTile(
            title: Text(category, textDirection: TextDirection.rtl),
            trailing: const Icon(Icons.arrow_back_ios_new, size: 16),
            onTap: () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => CategoryPage(title: category),
            )),
          ),
        )),
      ],
    );
  }
}

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title, style: const TextStyle(fontSize: 17))),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(28),
          child: Text(
            'سيتم إدراج الخطب هنا بعد إعدادها ومراجعة الآيات والأحاديث وتخريجها.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 17, height: 1.8),
          ),
        ),
      ),
    );
  }
}

class _SavedPage extends StatelessWidget {
  const _SavedPage();

  @override
  Widget build(BuildContext context) => const Center(
    child: Text('لا توجد خطب محفوظة حتى الآن', textDirection: TextDirection.rtl),
  );
}
