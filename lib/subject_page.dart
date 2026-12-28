import 'package:flutter/material.dart';

class SubjectDetailPage extends StatefulWidget {
  final String subjectName; final String year; final String totalBooks; final Color color;
  SubjectDetailPage({required this.subjectName, required this.year, required this.totalBooks, required this.color});
  @override _SubjectDetailPageState createState() => _SubjectDetailPageState();
}

class _SubjectDetailPageState extends State<SubjectDetailPage> {
  Set<String> bookmarks = {};
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: 4, child: Scaffold(
      appBar: AppBar(backgroundColor: widget.color, title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.subjectName, style: TextStyle(fontWeight: FontWeight.bold)), Text('${widget.year} • ${widget.totalBooks}', style: TextStyle(fontSize: 12))]), bottom: TabBar(tabs: [Tab(text: 'Books'), Tab(text: 'Videos'), Tab(text: 'Photos'), Tab(text: 'Slides')])),
      body: TabBarView(children: [
        ListView(padding: EdgeInsets.all(16), children: _books()),
        ListView(padding: EdgeInsets.all(16), children: [ _video('${widget.subjectName} - Full Lecture'), _video('${widget.subjectName} - Clinical Cases'), _video('${widget.subjectName} - Viva') ]),
        GridView.count(crossAxisCount: 2, shrinkWrap: true, padding: EdgeInsets.all(16), children: [ _photo('Image 1'), _photo('Image 2'), _photo('Image 3'), _photo('Image 4') ]),
        ListView(padding: EdgeInsets.all(16), children: [ ListTile(leading: Icon(Icons.slideshow, color: widget.color), title: Text('${widget.subjectName} - Slides 1'), subtitle: Text('PDF • 24 Slides'), onTap: () => _openPDF(context, '${widget.subjectName} Slides 1')), ListTile(leading: Icon(Icons.slideshow, color: widget.color), title: Text('${widget.subjectName} - Slides 2'), subtitle: Text('PDF • 30 Slides'), onTap: () => _openPDF(context, '${widget.subjectName} Slides 2')) ]),
      ]),
    ));
  }

  List<Widget> _books() {
    Map<String, List<Map<String, dynamic>>> data = {
      'Cardiology': [{'title': "Braunwald's Heart Disease", 'author': 'Braunwald • 12th Ed', 'p': 0.45}, {'title': 'ECG Made Easy', 'author': 'Hampton • 9th Ed', 'p': 0.72}],
      'Orthopaedics': [{'title': "Apley's System", 'author': 'Apley • 10th Ed', 'p': 0.55}, {'title': 'Maheshwari', 'author': 'Maheshwari • 6th Ed', 'p': 0.30}],
      'Physiology': [{'title': 'Guyton Textbook', 'author': 'Guyton • 14th Ed', 'p': 0.68}, {'title': 'Ganong Review', 'author': 'Barrett • 26th Ed', 'p': 0.32}],
      'Anatomy': [{'title': "Gray's Anatomy", 'author': 'Gray • 42nd Ed', 'p': 0.50}, {'title': 'B D Chaurasia', 'author': 'Chaurasia • 9th Ed', 'p': 0.80}],
    };
    var list = data[widget.subjectName] ?? [{'title': '${widget.subjectName} - Standard Textbook', 'author': 'Standard • Latest', 'p': 0.0}];
    return list.map((b) => Card(child: Padding(padding: EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(b['title'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))), IconButton(icon: Icon(bookmarks.contains(b['title']) ? Icons.bookmark : Icons.bookmark_border, color: widget.color), onPressed: () => setState(() { bookmarks.contains(b['title']) ? bookmarks.remove(b['title']) : bookmarks.add(b['title']); }))]),
      Text(b['author'], style: TextStyle(color: Colors.grey)),
      SizedBox(height: 10), LinearProgressIndicator(value: b['p'], color: widget.color),
      SizedBox(height: 8), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('${(b['p']*100).toInt()}% Read'), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: widget.color), onPressed: () => _openPDF(context, b['title']), child: Text('Open Book'))]),
    ])))).toList();
  }

  Widget _video(String t) => ListTile(leading: Icon(Icons.play_circle_fill, color: Colors.red, size: 40), title: Text(t), subtitle: Text('Dr. Sumaiya • 42 min'), onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Playing: $t - YouTube Link ekhane bosbe'))));
  Widget _photo(String l) => Card(child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.image, size: 40, color: Colors.grey), Text('${widget.subjectName} - $l')])));

  void _openPDF(BuildContext ctx, String title) {
    Navigator.push(ctx, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(title: Text(title), backgroundColor: widget.color), body: Center(child: Padding(padding: EdgeInsets.all(20), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.picture_as_pdf, size: 80, color: Colors.red), SizedBox(height: 16), Text(title, textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('PDF Viewer ekhane asbe.\nFirebase theke PDF link bosalei khulbe.', textAlign: TextAlign.center)]))))));
  }
}