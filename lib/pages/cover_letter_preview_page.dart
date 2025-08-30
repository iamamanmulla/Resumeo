import 'package:flutter/material.dart';

class CoverLetterPreviewPage extends StatelessWidget {
  final Map<String, dynamic> coverLetterData;

  const CoverLetterPreviewPage({super.key, required this.coverLetterData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cover Letter Preview")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("To: ${coverLetterData['recipient']}",
                    style: const TextStyle(fontSize: 18)),
                Text(
                    "${coverLetterData['position']} at ${coverLetterData['company']}"),
                const SizedBox(height: 20),
                Text(coverLetterData['body'],
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 20),
                Text(coverLetterData['closing'],
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
