import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AIResumePage extends StatefulWidget {
  const AIResumePage({super.key});

  @override
  State<AIResumePage> createState() => _AIResumePageState();
}

class _AIResumePageState extends State<AIResumePage> {
  final promptController = TextEditingController();
  bool isLoading = false;
  String? generatedResume;

  // Add your OpenAI API key here
  static const String openAIApiKey = "YOUR_OPENAI_API_KEY";
  static const String openAIUrl = 'https://api.openai.com/v1/chat/completions';

  @override
  void dispose() {
    promptController.dispose();
    super.dispose();
  }

  Future<void> generateResume() async {
    final prompt = promptController.text.trim();
    if (prompt.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a prompt')),
      );
      return;
    }

    setState(() {
      isLoading = true;
      generatedResume = null;
    });

    try {
      final String resumeContent = await callChatGPT(prompt);

      setState(() {
        generatedResume = resumeContent;
      });
    } catch (e, st) {
      // print stacktrace to console for debugging
      debugPrint('AI generation error: $e\n$st');

      // show more info to user (shortened)
      final msg = e.toString();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'Generation failed: ${msg.length > 200 ? "${msg.substring(0, 200)}..." : msg}')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  // ChatGPT API Integration Method
  Future<String> callChatGPT(String userPrompt) async {
    try {
      final response = await http.post(
        Uri.parse(openAIUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $openAIApiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are a professional resume writer. Create a well-structured, professional resume based on the user\'s input...'
            },
            {
              'role': 'user',
              'content': 'Create a professional resume based on: $userPrompt'
            }
          ],
          'max_tokens': 1500,
          'temperature': 0.7,
        }),
      );

      debugPrint('OpenAI response status: ${response.statusCode}');
      debugPrint('OpenAI response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices']?[0]?['message']?['content'];
        if (content is String && content.isNotEmpty) {
          return content;
        } else {
          throw Exception('API returned empty content');
        }
      } else {
        // include response body in the thrown exception for visibility
        throw Exception(
            'OpenAI API error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      // rethrow so caller can handle and show Snackbar/logs
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Resume Generator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: promptController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText:
                    'Describe your experience, skills, education, or the job you\'re targeting',
                border: OutlineInputBorder(),
                hintText:
                    'e.g., "5 years of Flutter development, computer science degree, looking for senior mobile developer position"',
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: isLoading ? null : generateResume,
              child: isLoading
                  ? const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Generate Resume with AI'),
            ),
            const SizedBox(height: 16),
            if (generatedResume != null)
              Expanded(
                child: Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SingleChildScrollView(
                      child: SelectableText(
                        generatedResume!,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
