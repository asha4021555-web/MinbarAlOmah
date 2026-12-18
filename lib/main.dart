import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'sermons.dart';
import 'sermon_model.dart';

void main() => runApp(const MinbarApp());

const green = Color(0xFF123C32);
const gold = Color(0xFFC9A45C);
const paper = Color(0xFFF7F4EC);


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
