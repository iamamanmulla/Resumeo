import 'package:flutter/material.dart';

class SimpleTemplate extends StatelessWidget {
  final Map<String, String> resumeData;

  const SimpleTemplate({super.key, required this.resumeData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resume Preview')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              resumeData['name'] ?? '',
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Text(resumeData['email'] ?? ''),
            const SizedBox(height: 20),
            const Text('Experience',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(resumeData['experience'] ?? ''),
            const SizedBox(height: 20),
            const Text('Education',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(resumeData['education'] ?? ''),
          ],
        ),
      ),
    );
  }
}
