import 'package:flutter/material.dart';

void main() => runApp(const GemcLibraryApp());

class GemcLibraryApp extends StatelessWidget {
  const GemcLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "GEMC E-Library",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
        ),
      ),
      home: const LoginSelectPage(),
    );
  }
}

class LoginSelectPage extends StatelessWidget {
  const LoginSelectPage({super.key});

  void openLogin(BuildContext context, String role, String password) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PasswordLoginPage(role: role, correctPassword: password),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Learner's Shelf - Login")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.menu_book, size: 90, color: Colors.teal),
              const SizedBox(height: 16),
              const Text("GEMC E-Library", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text("Learner's Shelf"),
              const SizedBox(height: 32),
              SizedBox(width: 280, child: ElevatedButton.icon(
                onPressed: () => openLogin(context, "Admin Login", "admin123"),
                icon: const Icon(Icons.admin_panel_settings),
                label: const Text("Admin Login"),
              )),
              const SizedBox(height: 16),
              SizedBox(width: 280, child: ElevatedButton.icon(
                onPressed: () => openLogin(context, "Teachers Login", "teacher123"),
                icon: const Icon(Icons.school),
                label: const Text("Teachers Login"),
              )),
              const SizedBox(height: 16),
              SizedBox(width: 280, child: ElevatedButton.icon(
                onPressed: () => openLogin(context, "Students Login", "student123"),
                icon: const Icon(Icons.person),
                label: const Text("Students Login"),
              )),
              const SizedBox(height: 40),
              const Text("Developed by Alpha Agentic Engineers", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

class PasswordLoginPage extends StatefulWidget {
  final String role;
  final String correctPassword;
  const PasswordLoginPage({super.key, required this.role, required this.correctPassword});

  @override
  State<PasswordLoginPage> createState() => _PasswordLoginPageState();
}

class _PasswordLoginPageState extends State<PasswordLoginPage> {
  final idController = TextEditingController();
  final passwordController = TextEditingController();
  bool showPassword = false;

  void doLogin() {
    if (idController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Age ID / Email dao")));
      return;
    }
    if (passwordController.text.trim() == widget.correctPassword) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage(title: widget.role)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Vul password! Abar try koro")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.role)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.lock, size: 70, color: Colors.teal),
              const SizedBox(height: 20),
              Text(widget.role, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              SizedBox(width: 320, child: TextField(
                controller: idController,
                decoration: const InputDecoration(labelText: "ID / Email", border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
              )),
              const SizedBox(height: 16),
              SizedBox(width: 320, child: TextField(
                controller: passwordController,
                obscureText: !showPassword,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(showPassword ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => showPassword = !showPassword),
                  ),
                ),
              )),
              const SizedBox(height: 24),
              SizedBox(width: 320, child: ElevatedButton(
                onPressed: doLogin,
                child: const Text("Login"),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String title;
  const HomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final subjects = ["Anatomy", "Physiology", "Biochemistry", "Pathology", "Pharmacology", "Microbiology", "Community Medicine", "Forensic Medicine"];
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginSelectPage())),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.book, color: Colors.teal),
              title: Text(subjects[index]),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${subjects[index]} khula hobe")));
              },
            ),
          );
        },
      ),
    );
  }
}