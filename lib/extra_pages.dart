import 'package:flutter/material.dart';

class ExtraPage extends StatelessWidget {
  final String title; ExtraPage({required this.title});
  @override
  Widget build(BuildContext context) {
    Map<String, List<String>> data = {
      'Journal': ['Bangladesh Medical Journal - Vol 52', 'Lancet - Cardiology Special', 'BMJ - Recent Guidelines'],
      'Magazine': ['Kormochari Health Magazine - Dec 2026', 'Medi Voice - Student Edition', 'Health & Life - Special'],
      'Protocol': ['MI Management Protocol - SKMC', 'Dengue Management Protocol - DGHS', 'Sepsis Protocol - ICU'],
      'CME': ['CME: ECG Interpretation - 2 Credits', 'CME: Diabetes Update - 3 Credits', 'CME: Basic Life Support - 1 Credit'],
    };
    var list = data[title] ?? ['Coming Soon'];
    return Scaffold(appBar: AppBar(title: Text(title), backgroundColor: Color(0xFF6C4CF1)), body: ListView.builder(padding: EdgeInsets.all(16), itemCount: list.length, itemBuilder: (_, i) => Card(child: ListTile(leading: Icon(Icons.article, color: Color(0xFF6C4CF1)), title: Text(list[i]), subtitle: Text('$title • SKMC e-Library'), trailing: Icon(Icons.download), onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Downloading: ${list[i]}')))))));
  }
}

class BookmarkPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('My Bookmarks'), backgroundColor: Color(0xFF6C4CF1)), body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.bookmark, size: 60, color: Colors.grey), Text('Tomar bookmark kora boi ekhane dekhabe'), Text('Subject page theke bookmark icon e click koro', style: TextStyle(color: Colors.grey))])));
  }
}