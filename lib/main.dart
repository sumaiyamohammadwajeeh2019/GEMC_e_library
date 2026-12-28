import 'package:flutter/material.dart';

void main() => runApp(const LearnersShelf());

class LearnersShelf extends StatelessWidget {
  const LearnersShelf({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Learner's Shelf",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Learner's Shelf - Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.menu_book, size: 80, color: Colors.teal),
            const SizedBox(height: 20),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminLoginPage())),
              child: const Text('Admin Login'),
            )),
            const SizedBox(height: 12),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HomePage(role: 'Teacher', isAdmin: false))),
              child: const Text('Teachers Login'),
            )),
            const SizedBox(height: 12),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HomePage(role: 'Student', isAdmin: false))),
              child: const Text('Students Login'),
            )),
            const SizedBox(height: 40),
            const Text('Developed by Alpha Agentic Engineers', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class AdminLoginPage extends StatelessWidget {
  const AdminLoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    final posts = ['Head of the MEU','GS of the MEU','Academic Co-ordinator','Developer'];
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Login by Post')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: posts.map((p) => Card(child: ListTile(
          leading: const Icon(Icons.admin_panel_settings),
          title: Text(p),
          trailing: const Icon(Icons.arrow_forward_ios),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage(role: p, isAdmin: true))),
        ))).toList(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String role;
  final bool isAdmin;
  const HomePage({super.key, required this.role, required this.isAdmin});
  @override
  Widget build(BuildContext context) {
    final subjects = ['Anatomy','Physiology','Biochemistry','Pathology','Pharmacology','Microbiology','Community Medicine','Forensic Medicine'];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Learner's Shelf"),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QrPage())),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Welcome, $role', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          if (isAdmin)
            ElevatedButton.icon(
              onPressed: () => showUploadDialog(context),
              icon: const Icon(Icons.upload_file),
              label: const Text('Upload PDF (Compress)'),
            ),
          const SizedBox(height: 20),
          const Text('Subjects', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ...subjects.map((s) => Card(child: ListTile(
            title: Text(s),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SubjectPage(title: s, isAdmin: isAdmin))),
          ))),
          const SizedBox(height: 20),
          const Text('CME', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Card(child: ListTile(title: const Text('Teaching Methodology'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SubjectPage(title: 'Teaching Methodology', isAdmin: isAdmin))))),
          Card(child: ListTile(title: const Text('Research Methodology'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SubjectPage(title: 'Research Methodology', isAdmin: isAdmin))))),
          const SizedBox(height: 20),
          const Text('Protocols', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Card(child: ListTile(title: const Text('Research Protocol'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SubjectPage(title: 'Research Protocol', isAdmin: isAdmin))))),
          Card(child: ListTile(title: const Text('Guidelines'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SubjectPage(title: 'Guidelines', isAdmin: isAdmin))))),
          const SizedBox(height: 30),
          const Center(child: Text('Developed by Alpha Agentic Engineers', style: TextStyle(color: Colors.grey))),
        ],
      ),
    );
  }
}

void showUploadDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Upload PDF'),
      content: const Text('PDF select korle compress kore upload hobe.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Select PDF')),
      ],
    ),
  );
}

class QrPage extends StatelessWidget {
  const QrPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Code')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.qr_code_2, size: 200),
            SizedBox(height: 16),
            Text("Learner's Shelf QR Code"),
          ],
        ),
      ),
    );
  }
}

class SubjectPage extends StatelessWidget {
  final String title;
  final bool isAdmin;
  const SubjectPage({super.key, required this.title, required this.isAdmin});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: ['Books','Videos','Photos','Notes'].map((e) => Card(
          child: ListTile(leading: const Icon(Icons.folder), title: Text(e), trailing: const Icon(Icons.arrow_forward_ios)),
        )).toList(),
      ),
      floatingActionButton: isAdmin
          ? FloatingActionButton.extended(
              onPressed: () => showUploadDialog(context),
              icon: const Icon(Icons.upload),
              label: const Text('Upload PDF'),
            )
          : null,
    );
  }
}