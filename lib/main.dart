import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:resumeo/pages/login_page.dart';
import 'package:resumeo/pages/home_page.dart';
import 'package:resumeo/pages/resume_editor_page.dart';
import 'package:resumeo/pages/cover_letter_editor_page.dart';
import 'package:resumeo/pages/cover_letter_preview_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ResumeoApp());
}

class ResumeoApp extends StatelessWidget {
  const ResumeoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resumeo',
      theme: ThemeData(primarySwatch: Colors.teal),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/editor': (context) => const ResumeEditorPage(),
        '/coverLetter': (context) => const CoverLetterEditorPage(),
      },
      // Handle dynamic routes with arguments like coverPreview
      onGenerateRoute: (settings) {
        if (settings.name == '/coverPreview') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => CoverLetterPreviewPage(coverLetterData: args),
          );
        }
        return null;
      },
    );
  }
}
