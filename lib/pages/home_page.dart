import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:resumeo/pages/login_page.dart';
import 'package:resumeo/services/auth_service.dart';
import 'package:resumeo/pages/resume_editor_page.dart';
import 'package:resumeo/pages/ai_resume_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void logout(BuildContext context) async {
    await AuthService().signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
            tooltip: 'Logout',
          )
        ],
      ),
      body: Center(
        child: user == null
            ? const Text("No user info available.")
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Welcome!", style: TextStyle(fontSize: 24)),
                  const SizedBox(height: 10),
                  Text("Name: ${user.displayName ?? 'User'}"),
                  Text("Email: ${user.email ?? 'N/A'}"),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AIResumePage()),
                      );
                    },
                    child: const Text('Generate Resume with AI'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ResumeEditorPage(),
                        ),
                      );
                    },
                    child: const Text('Create/Edit Resume'),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/coverLetter');
                    },
                    child: const Text('Create Cover Letter'),
                  ),
                ],
              ),
      ),
    );
  }
}
