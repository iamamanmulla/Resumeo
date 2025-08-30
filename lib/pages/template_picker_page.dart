import 'package:flutter/material.dart';
import 'package:resumeo/templates/simple_template.dart';

class TemplatePickerPage extends StatelessWidget {
  final Map<String, String> resumeData;

  const TemplatePickerPage({super.key, required this.resumeData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Resume Template')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text('Simple Template'),
            subtitle: const Text('Clean and minimal'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SimpleTemplate(resumeData: resumeData),
                ),
              );
            },
          ),
          // You can add more templates here.
        ],
      ),
    );
  }
}
