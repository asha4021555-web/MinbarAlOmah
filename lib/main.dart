import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'additional_sermons.dart';
import 'sermon_model.dart';

void main() => runApp(const MinbarApp());

const green = Color(0xFF123C32);
const gold = Color(0xFFC9A45C);
const paper = Color(0xFFF7F4EC);

class Sermon {
  final String title, category, intro, first, second, dua;
  const Sermon(this.title, this.category, this.intro, this.first, this.second, this.dua);
  String get fullText => '$intro\n\nالخطبة الأولى\n$first\n\nالخطبة الثانية\n$second\n\nالدعاء\n$dua';
}

const sermons = <Sermon>[
Sermon('التقوى زاد المؤمن','الإيمان والأخلاق',
'الحمد لله الذي أمر عباده بتقواه، ووعد المتقين بالفلاح والنجاة، وأشهد أن لا إله إلا الله وحده لا شريك له، وأشهد أن محمدًا عبده ورسوله. أما بعد، فأوصيكم عباد الله ونفسي بتقوى الله.',
'عباد الله، التقوى وصية الله للأولين والآخرين، قال تعالى: ﴿وَلَقَدْ وَصَّيْنَا الَّذِينَ أُوتُوا الْكِتَابَ مِنْ قَبْلِكُمْ وَإِيَّاكُمْ أَنِ اتَّقُوا اللَّهَ﴾ [النساء: 131]. وليست التقوى كلمة تقال باللسان، بل إيمان يصدق في القلب، وعمل يظهر على الجوارح، ومراقبة لله في السر والعلن.\nومن علامات التقوى المحافظة على الصلاة، وأداء الأمانة، وصدق الحديث، وكف الأذى، والبعد عن الحرام. قال تعالى: ﴿إِنَّ أَكْرَمَكُمْ عِنْدَ اللَّهِ أَتْقَاكُمْ﴾ [الحجرات: 13]. فلا يغتر أحد بمال أو منصب أو نسب؛ فالميزان عند الله هو التقوى والعمل الصالح.',
'واعلموا أن التقوى تظهر عند الاختلاف والغضب، وعند القدرة على الظلم، وعندما يغيب الناس ولا يغيب علم الله. فحاسبوا أنفسكم قبل أن تحاسبوا، وردوا الحقوق إلى أهلها، وبادروا بالتوبة، وأحسنوا إلى من حولكم.',
'اللهم ارزقنا تقواك في السر والعلن، وأصلح قلوبنا وأعمالنا، واغفر لنا ولوالدينا وللمؤمنين والمؤمنات، وصل اللهم وسلم على نبينا محمد.'),
Sermon('المحافظة على الصلاة','العبادات والطاعات',
'الحمد لله رب العالمين، جعل الصلاة صلة بين العبد وربه، وأشهد أن لا إله إلا الله، وأشهد أن محمدًا رسول الله. أما بعد، فاتقوا الله عباد الله، واعلموا أن الصلاة عماد الدين.',
'الصلاة أعظم أركان الإسلام بعد الشهادتين، وهي فريضة في اليوم والليلة، قال تعالى: ﴿حَافِظُوا عَلَى الصَّلَوَاتِ وَالصَّلَاةِ الْوُسْطَى وَقُومُوا لِلَّهِ قَانِتِينَ﴾ [البقرة: 238]. فلا تؤخروا الصلاة عن وقتها، ولا تجعلوا أعمال الدنيا تشغلكم عن نداء الله.\nومن المحافظة عليها أداؤها بخشوع وطمأنينة، وإتمام ركوعها وسجودها، وتعليم الأبناء حبها والرفق بهم في تربيتهم عليها. قال تعالى: ﴿وَأْمُرْ أَهْلَكَ بِالصَّلَاةِ وَاصْطَبِرْ عَلَيْهَا﴾ [طه: 132].',
'ابدؤوا بإصلاح صلاتكم، وحافظوا على الجماعة حيث تيسر، ولا تيأسوا إن قصّرتم؛ بل توبوا وعودوا، فإن باب الله مفتوح. واجعلوا للصلاة مكانها الأول في جدول يومكم.',
'اللهم أعنا على ذكرك وشكرك وحسن عبادتك، واجعل الصلاة قرة أعيننا، وأصلح أبناءنا ونساءنا، واغفر لنا وارحمنا.'),
Sermon('بر الوالدين','الأسرة والحقوق',
'الحمد لله الذي أمر بالإحسان، ونهى عن العقوق والعدوان، وأشهد أن لا إله إلا الله وأشهد أن محمدًا عبده ورسوله. أما بعد، فاتقوا الله وأحسنوا إلى الوالدين.',
'قرن الله حق الوالدين بحقه فقال سبحانه: ﴿وَقَضَىٰ رَبُّكَ أَلَّا تَعْبُدُوا إِلَّا إِيَّاهُ وَبِالْوَالِدَيْنِ إِحْسَانًا﴾ [الإسراء: 23]. والإحسان إليهما يكون بالكلمة الطيبة، وخفض الجناح، وقضاء الحاجة، والصبر على كبرهما، والدعاء لهما.\nوحذر الله من أدنى صور الأذى فقال: ﴿فَلَا تَقُلْ لَهُمَا أُفٍّ وَلَا تَنْهَرْهُمَا﴾ [الإسراء: 23]. فكيف بمن يرفع صوته أو يهجرهما أو يضيع حقهما؟',
'ومن البر أن يصل الإنسان أصدقاء والديه وأقاربهما، وأن يذكر فضلهما، وأن ينفق عليهما عند حاجتهما بقدر استطاعته. ومن فقد والديه فليكثر من الدعاء والصدقة عنهما وصلة رحمهما.',
'اللهم اغفر لآبائنا وأمهاتنا، وارحمهما كما ربيانا صغارًا، وأعننا على برهما أحياءً وأمواتًا، واجعل بيوتنا عامرة بالمودة والرحمة.'),
Sermon('حفظ اللسان','الأخلاق والآداب',
'الحمد لله الذي يعلم السر وأخفى، وأشهد أن لا إله إلا الله وحده لا شريك له، وأشهد أن محمدًا عبده ورسوله. أما بعد، فاتقوا الله واحفظوا ألسنتكم.',
'اللسان نعمة عظيمة، وقد يكون سببًا في رفعة صاحبه أو هلاكه. قال تعالى: ﴿مَا يَلْفِظُ مِنْ قَوْلٍ إِلَّا لَدَيْهِ رَقِيبٌ عَتِيدٌ﴾ [ق: 18]. ومن حفظ اللسان ترك الكذب والغيبة والنميمة والسخرية والسب، والابتعاد عن نشر الشائعات والاتهامات بغير بينة.\nقال الله تعالى: ﴿وَلَا يَغْتَبْ بَعْضُكُمْ بَعْضًا﴾ [الحجرات: 12]. فكم من كلمة فرقت أسرة، وكم من إشاعة أفسدت بين الناس، وكم من رسالة ندم صاحبها على نشرها.',
'عوّدوا ألسنتكم ذكر الله والكلمة الطيبة والإصلاح بين المتخاصمين. وقبل أن تتكلم أو تنشر اسأل نفسك: هل في كلامي خير؟ وهل أعلم صحته؟ وهل يرضي الله؟',
'اللهم طهر ألسنتنا من الكذب والغيبة، وقلوبنا من الحقد، وأعمالنا من الرياء، واجعلنا مفاتيح للخير مغاليق للشر.'),
Sermon('التوبة والرجوع إلى الله','التوبة والآخرة',
'الحمد لله واسع المغفرة، يقبل التوبة عن عباده ويعفو عن السيئات، وأشهد أن لا إله إلا الله وأشهد أن محمدًا عبده ورسوله. أما بعد، فاتقوا الله وبادروا بالتوبة.',
'كل بني آدم يخطئ، وخير الناس من رجع إلى الله وأناب. قال تعالى: ﴿قُلْ يَا عِبَادِيَ الَّذِينَ أَسْرَفُوا عَلَىٰ أَنْفُسِهِمْ لَا تَقْنَطُوا مِنْ رَحْمَةِ اللَّهِ إِنَّ اللَّهَ يَغْفِرُ الذُّنُوبَ جَمِيعًا﴾ [الزمر: 53]. فلا يقنط مذنب من رحمة الله، ولا يؤخر التوبة بحجة كثرة الذنوب.\nوالتوبة الصادقة تكون بالإقلاع عن الذنب، والندم عليه، والعزم على عدم العودة، ورد الحقوق إلى أصحابها إن تعلق الذنب بحقوق العباد.',
'لا تنتظروا زمنًا معينًا لتتوبوا؛ فالأعمار لا يعلمها إلا الله. جددوا التوبة، وأكثروا من الاستغفار والعمل الصالح، وأغلقوا أبواب المعصية، وصاحبوا أهل الخير.',
'اللهم تب علينا توبة نصوحًا، واغفر ذنوبنا، واستر عيوبنا، وأحسن خاتمتنا، ولا تجعلنا من القانطين من رحمتك.'),
Sermon('الأمانة وأداء الحقوق','المعاملات والحقوق',
'الحمد لله الذي أمر بأداء الأمانات، وأشهد أن لا إله إلا الله وأشهد أن محمدًا رسول الله. أما بعد، فاتقوا الله وأدوا الحقوق إلى أهلها.',
'الأمانة خلق عظيم لا يستقيم مجتمع بدونه، قال تعالى: ﴿إِنَّ اللَّهَ يَأْمُرُكُمْ أَنْ تُؤَدُّوا الْأَمَانَاتِ إِلَىٰ أَهْلِهَا﴾ [النساء: 58]. والأمانة ليست في المال وحده؛ بل في العمل، والوقت، والكلمة، والمسؤولية، وأسرار الناس.\nومن الأمانة أن يتقن العامل عمله، وأن يصدق التاجر في بيعه، وأن يحفظ الموظف مصالح الناس، وأن يرد الإنسان ما استودع عنده.',
'احذروا أكل أموال الناس بالباطل، والمماطلة في الحقوق، والغش في البيع والشراء. ومن كان عليه حق فليبادر برده أو طلب المسامحة من صاحبه.',
'اللهم اجعلنا من أهل الصدق والأمانة، وأعنّا على أداء الحقوق، وبارك في أرزاقنا وأعمالنا، واصرف عنا الحرام.'),
Sermon('الرحمة والتراحم بين الناس','الأخلاق والآداب',
'الحمد لله الرحمن الرحيم، وأشهد أن لا إله إلا الله وأشهد أن محمدًا عبده ورسوله. أما بعد، فاتقوا الله وتراحموا فيما بينكم.',
'الرحمة خلق يحبه الله، وهي تشمل الصغير والكبير، والقريب والبعيد، والإنسان والحيوان. قال تعالى في وصف نبيه ﷺ: ﴿وَمَا أَرْسَلْنَاكَ إِلَّا رَحْمَةً لِلْعَالَمِينَ﴾ [الأنبياء: 107]. ومن الرحمة تفريج الكرب، وإغاثة المحتاج، والرفق بالضعيف، والعفو عند المقدرة.\nوالرحمة لا تعني ترك الحق أو إقرار الظلم، بل تعني العدل مع الإحسان، والنصيحة برفق، والإصلاح بين الناس.',
'ابدؤوا بالرحمة في بيوتكم، وفي الطريق والعمل، وارحموا أبناءكم وكبار السن، ولا تجعلوا الخلاف سببًا للظلم أو القطيعة.',
'اللهم املأ قلوبنا رحمة، وأصلح ذات بيننا، وأطعم جائعنا، واكس عارينا، واشف مرضانا، وارحم موتانا.'),
Sermon('الاستعداد لشهر رمضان','المناسبات والمواسم الهجرية',
'الحمد لله الذي جعل مواسم الخير فرصًا للطاعة، وأشهد أن لا إله إلا الله وأشهد أن محمدًا رسول الله. أما بعد، فاتقوا الله واستعدوا للطاعات.',
'من رحمة الله بعباده أن جعل لهم مواسم يتزودون فيها من الخير، وشهر رمضان شهر الصيام والقرآن. قال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا كُتِبَ عَلَيْكُمُ الصِّيَامُ كَمَا كُتِبَ عَلَى الَّذِينَ مِنْ قَبْلِكُمْ لَعَلَّكُمْ تَتَّقُونَ﴾ [البقرة: 183]. والاستعداد يكون بالتوبة، ورد المظالم، وتعلم أحكام الصيام، وتنظيم الوقت، والعزم على المحافظة على الصلاة والقرآن.\nولا تجعلوا رمضان موسم الطعام والسهر فقط، بل اجعلوه موسم إصلاح القلب واللسان والعمل.',
'استقبلوا الشهر بقلوب صافية، وتعاونوا على البر، وأطعموا المحتاج، وصلوا الأرحام. ولا تخصصوا عبادة بوقت أو عدد لم يثبت به دليل صحيح.',
'اللهم بلغنا رمضان وأعنا فيه على الصيام والقيام وغض البصر وحفظ اللسان، وتقبل منا صالح الأعمال.'),
Sermon('فضل العشر الأوائل من ذي الحجة','المناسبات والمواسم الهجرية',
'الحمد لله الذي فضل بعض الأزمنة على بعض، وأشهد أن لا إله إلا الله وأشهد أن محمدًا عبده ورسوله. أما بعد، فاتقوا الله واغتنموا مواسم الطاعات.',
'العشر الأوائل من ذي الحجة أيام عظيمة، والعمل الصالح فيها له فضل كبير. قال النبي ﷺ: «ما من أيام العمل الصالح فيها أحب إلى الله من هذه الأيام» رواه البخاري. فاجتهدوا في الصلاة والذكر والصدقة والصيام لمن تيسر له، والإحسان إلى الخلق.\nويوم عرفة من أعظم أيام العام، ويشرع لغير الحاج صومه، وقد ثبت في صحيح مسلم أن صيامه يكفر السنة الماضية والباقية.',
'ومن أراد الأضحية فليتعلم أحكامها، ويمسك عن شعره وأظفاره إذا دخلت العشر حتى يضحي، وفق الحديث الثابت في صحيح مسلم. ولتكن هذه الأيام فرصة لتجديد التوبة وكثرة الذكر.',
'اللهم أعنا على ذكرك وشكرك وحسن عبادتك، وتقبل من الحجاج حجهم، ومن المسلمين صالح أعمالهم، واغفر لنا ولوالدينا.'),
Sermon('الهجرة النبوية دروس وعبر','السيرة النبوية',
'الحمد لله الذي نصر رسوله وأعز دينه، وأشهد أن لا إله إلا الله وأشهد أن محمدًا عبده ورسوله. أما بعد، فاتقوا الله وتأملوا دروس السيرة.',
'الهجرة النبوية حدث عظيم في تاريخ الأمة، وفيها دروس في التوكل والأخذ بالأسباب والصبر والتضحية. قال تعالى: ﴿إِلَّا تَنْصُرُوهُ فَقَدْ نَصَرَهُ اللَّهُ﴾ [التوبة: 40]. فقد بذل النبي ﷺ الأسباب، واختار الرفيق، وأحسن التخطيط، ثم توكل على الله.\nوفي الغار قال لصاحبه كما أخبر القرآن: ﴿لَا تَحْزَنْ إِنَّ اللَّهَ مَعَنَا﴾ [التوبة: 40]. فاجتمع صدق التوكل مع العمل المنظم.',
'نتعلم من الهجرة أن الثبات يحتاج صبرًا، وأن نصرة الحق تكون بالحكمة والعمل، وأن الأخوة الصادقة تظهر في المواقف الصعبة. وليست الهجرة مجرد ذكرى، بل انتقال من المعصية إلى الطاعة.',
'اللهم ارزقنا صدق الإيمان وحسن التوكل، وثبتنا على الحق، واجمع قلوب المسلمين على الهدى.'),
Sermon('حقوق الجار','الأخلاق والآداب',
'الحمد لله الذي أمر بالإحسان إلى الجار، وأشهد أن لا إله إلا الله وأشهد أن محمدًا عبده ورسوله. أما بعد، فأحسنوا إلى جيرانكم.',
'للجار حق عظيم في الإسلام، وقد أمر الله بالإحسان إليه فقال: ﴿وَالْجَارِ ذِي الْقُرْبَىٰ وَالْجَارِ الْجُنُبِ﴾ [النساء: 36]. ومن حق الجار كف الأذى، واحترام الخصوصية، ومساعدته عند الحاجة، ومشاركته في المعروف.\nومن صور الأذى رفع الأصوات، وإلقاء القمامة، وإغلاق الطريق، والتعدي على المرافق، والتدخل في شؤون الناس بغير حق.',
'اجعلوا بيوتكم مصدر أمن لجيرانكم، وابدؤوا بالسلام والكلمة الطيبة، وتفقدوا المحتاج والمريض، ولا تقابلوا الإساءة بإساءة إن قدرتم على العفو والإصلاح.',
'اللهم أصلح أحوالنا، وأدم المودة بين جيراننا، واصرف عنا الشحناء والعداوة، واجعلنا من المحسنين.'),
Sermon('تربية الأبناء على الصلاة والأخلاق','الأسرة وتربية الأبناء',
'الحمد لله الذي وهب الأبناء وجعل تربيتهم أمانة، وأشهد أن لا إله إلا الله وأشهد أن محمدًا رسول الله. أما بعد، فاتقوا الله في أولادكم.',
'الأبناء أمانة يسأل عنها الوالدان، والتربية ليست طعامًا ولباسًا فقط، بل إيمان وخلق وقدوة. قال تعالى: ﴿يَا أَيُّهَا الَّذِينَ آمَنُوا قُوا أَنْفُسَكُمْ وَأَهْلِيكُمْ نَارًا﴾ [التحريم: 6]. وأعظم ما يعين على التربية أن يرى الطفل والديه يحافظان على الصلاة والصدق والأمانة.\nعلموا أبناءكم الصلاة برفق وصبر، واستمعوا إليهم، واحموهم من رفقاء السوء والمحتوى الضار، وامدحوا الخير فيهم.',
'لا تجعلوا التربية كلها صراخًا وعقابًا، ولا تتركوا الأبناء بلا توجيه. اجمعوا بين الحزم والرحمة، وخصصوا وقتًا للحوار والمتابعة والدعاء.',
'اللهم أصلح أبناءنا وذرياتنا، واجعلهم قرة أعين لنا، واحفظهم من الفتن، ووفقنا لحسن تربيتهم.')
  ...additionalSermons,
];

class MinbarApp extends StatelessWidget {
 const MinbarApp({super.key});
 @override
 Widget build(BuildContext context)=>MaterialApp(
  debugShowCheckedModeBanner:false,title:'منبر الأمة',
  theme:ThemeData(useMaterial3:true,scaffoldBackgroundColor:paper,colorScheme:ColorScheme.fromSeed(seedColor:green,primary:green),appBarTheme:const AppBarTheme(backgroundColor:green,foregroundColor:Colors.white,centerTitle:true)),
  home:const HomePage());
}

class HomePage extends StatefulWidget { const HomePage({super.key}); @override State<HomePage> createState()=>_HomePageState(); }
class _HomePageState extends State<HomePage>{
 int tab=0; String query=''; Set<String> saved={}; bool loaded=false;
 final categories=['المناسبات والمواسم الهجرية','السيرة النبوية','الأنبياء والصحابة','العبادات والطاعات','الأخلاق والآداب','الأسرة وتربية الأبناء','الشباب وقضايا المجتمع','التوبة والآخرة','المعاملات والحقوق','الإيمان والأخلاق'];
 @override void initState(){super.initState();_load();}
 Future<void> _load() async {final p=await SharedPreferences.getInstance();if(!mounted)return;setState(()=>saved=p.getStringList('saved_sermons')?.toSet()??{});}
 Future<void> _toggle(Sermon s) async {setState(()=>saved.contains(s.title)?saved.remove(s.title):saved.add(s.title));final p=await SharedPreferences.getInstance();await p.setStringList('saved_sermons',saved.toList());}
 List<Sermon> get filtered=>sermons.where((s)=>s.title.contains(query)||s.category.contains(query)||s.fullText.contains(query)).toList();
 @override Widget build(BuildContext context)=>Scaffold(
  appBar:AppBar(title:const Text('منبر الأمة',style:TextStyle(fontWeight:FontWeight.bold)),actions:[IconButton(onPressed:()=>showAboutDialog(context:context,applicationName:'منبر الأمة',applicationVersion:'1.0.0',applicationLegalese:'موسوعة خطب الجمعة'),icon:const Icon(Icons.info_outline))]),
  body:IndexedStack(index:tab,children:[_home(),_categories(),_saved()]),
  bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),destinations:const[NavigationDestination(icon:Icon(Icons.home_outlined),selectedIcon:Icon(Icons.home),label:'الرئيسية'),NavigationDestination(icon:Icon(Icons.menu_book_outlined),selectedIcon:Icon(Icons.menu_book),label:'الأقسام'),NavigationDestination(icon:Icon(Icons.bookmark_border),selectedIcon:Icon(Icons.bookmark),label:'المفضلة')]));
 Widget _search()=>TextField(textDirection:TextDirection.rtl,onChanged:(v)=>setState(()=>query=v.trim()),decoration:InputDecoration(hintText:'ابحث عن خطبة أو موضوع',prefixIcon:const Icon(Icons.search),filled:true,fillColor:Colors.white,border:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:BorderSide.none)));
 Widget _home()=>ListView(padding:const EdgeInsets.all(16),children:[
  Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(color:green,borderRadius:BorderRadius.circular(20),border:Border.all(color:gold)),child:const Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('منبر الأمة',style:TextStyle(color:gold,fontSize:27,fontWeight:FontWeight.bold)),SizedBox(height:8),Text('موسوعة خطب الجمعة',style:TextStyle(color:Colors.white,fontSize:18)),Text('خطب مكتوبة وجاهزة للقراءة دون إنترنت',style:TextStyle(color:Colors.white70))])),
  const SizedBox(height:16),_search(),const SizedBox(height:16),const Text('خطب مقترحة',textDirection:TextDirection.rtl,style:TextStyle(fontSize:20,fontWeight:FontWeight.bold,color:green)),
  ...filtered.map(_sermonTile),if(filtered.isEmpty)const Padding(padding:EdgeInsets.all(24),child:Text('لا توجد نتائج مطابقة',textDirection:TextDirection.rtl,textAlign:TextAlign.center))
 ]);
 Widget _categories()=>ListView(padding:const EdgeInsets.all(16),children:[_search(),const SizedBox(height:12),...categories.map((c){final list=sermons.where((s)=>s.category==c).toList();if(list.isEmpty)return const SizedBox.shrink();return Card(color:Colors.white,elevation:0,child:ExpansionTile(title:Text(c,textDirection:TextDirection.rtl,style:const TextStyle(fontWeight:FontWeight.bold)),children:list.map(_sermonTile).toList()));})]);
 Widget _saved()=>ListView(padding:const EdgeInsets.all(16),children:[const Text('الخطب المحفوظة',textDirection:TextDirection.rtl,style:TextStyle(fontSize:21,fontWeight:FontWeight.bold,color:green)),...sermons.where((s)=>saved.contains(s.title)).map(_sermonTile),if(saved.isEmpty)const Padding(padding:EdgeInsets.all(30),child:Text('لم تحفظ أي خطبة بعد',textDirection:TextDirection.rtl,textAlign:TextAlign.center))]);
 Widget _sermonTile(Sermon s)=>Card(color:Colors.white,elevation:0,child:ListTile(title:Text(s.title,textDirection:TextDirection.rtl,style:const TextStyle(fontWeight:FontWeight.w600)),subtitle:Text(s.category,textDirection:TextDirection.rtl),leading:IconButton(icon:Icon(saved.contains(s.title)?Icons.bookmark:Icons.bookmark_border,color:green),onPressed:()=>_toggle(s)),trailing:const Icon(Icons.chevron_left),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>SermonPage(sermon:s,isSaved:saved.contains(s.title),onSave:()=>_toggle(s))))));
}

class SermonPage extends StatefulWidget{const SermonPage({super.key,required this.sermon,required this.isSaved,required this.onSave});final Sermon sermon;final bool isSaved;final VoidCallback onSave;@override State<SermonPage> createState()=>_SermonPageState();}
class _SermonPageState extends State<SermonPage>{double font=18;bool saved=false;@override void initState(){super.initState();saved=widget.isSaved;}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(widget.sermon.title,style:const TextStyle(fontSize:17)),actions:[IconButton(onPressed:(){widget.onSave();setState(()=>saved=!saved);},icon:Icon(saved?Icons.bookmark:Icons.bookmark_border)),PopupMenuButton<double>(onSelected:(v)=>setState(()=>font=v),itemBuilder:(_)=>const[PopupMenuItem(value:16,child:Text('خط صغير')),PopupMenuItem(value:18,child:Text('خط متوسط')),PopupMenuItem(value:22,child:Text('خط كبير')),PopupMenuItem(value:26,child:Text('خط أكبر'))])]),body:SelectionArea(child:ListView(padding:const EdgeInsets.all(20),children:[Text(widget.sermon.intro,textDirection:TextDirection.rtl,textAlign:TextAlign.justify,style:TextStyle(fontSize:font,height:1.9)),const SizedBox(height:18),_part('الخطبة الأولى',widget.sermon.first),_part('الخطبة الثانية',widget.sermon.second),_part('الدعاء الختامي',widget.sermon.dua),const SizedBox(height:24),const Text('تنبيه: راجع الخطيب النص والتخريج قبل الإلقاء، وأضف ما يناسب واقع المصلين دون نسبة قول إلى الشرع بغير تثبت.',textDirection:TextDirection.rtl,style:TextStyle(color:Colors.black54,height:1.7,fontSize:13))])));
 Widget _part(String title,String body)=>Padding(padding:const EdgeInsets.only(bottom:20),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[Text(title,textDirection:TextDirection.rtl,style:const TextStyle(fontSize:21,fontWeight:FontWeight.bold,color:green)),const SizedBox(height:8),Text(body,textDirection:TextDirection.rtl,textAlign:TextAlign.justify,style:TextStyle(fontSize:font,height:1.9))]));}
