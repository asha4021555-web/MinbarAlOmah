class Sermon {
  final String title, category, intro, first, second, dua;
  const Sermon(this.title, this.category, this.intro, this.first, this.second, this.dua);
  String get fullText => '$intro\n\nالخطبة الأولى\n$first\n\nالخطبة الثانية\n$second\n\nالدعاء\n$dua';
}
